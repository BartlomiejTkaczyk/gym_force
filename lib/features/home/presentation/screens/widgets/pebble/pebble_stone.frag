#version 460 core

#include <flutter/runtime_effect.glsl>

// Draws the stone of a Pebble: its outline, shading, torn edge and shadow.
//
// Lengths are in units of a box 100 units wide that the stone fills. The box
// starts at the origin of the canvas. Angles are in radians and grow
// clockwise from the positive x axis.

precision highp float;

uniform float uSize;        // Width of the box in logical pixels.
uniform float uPixelRatio;  // Device pixels per logical pixel.

uniform vec3 uTint;   // Body of the stone.
uniform vec3 uShade;  // Its shadow side.

// The outline. A shape is described in stoneRadius.
uniform vec4 uShape;         // The smooth stone.
uniform vec4 uWaveCounts;    // Bulges each of the four waves makes around the edge.
uniform vec4 uCalmWaves;     // Size of each calm wave...
uniform vec4 uCalmShifts;    // ...and how far it has travelled around the edge.
uniform vec4 uFlowWaves;     // The same for the flowing waves.
uniform vec4 uFlowShifts;
uniform float uAngular;      // 0 = smooth stone, 1 = angular stone with a torn edge.
uniform vec4 uAngularShape;  // The angular stone.
uniform float uSpin;         // Its turn.

uniform float uFlow;  // Strength of the circling sheen, from 0 to 1.
uniform vec2 uSheen;  // Centre of the sheen, as a fraction of the box.

uniform float uSplit;       // 0 = one colour, 1 = split in two colours.
uniform vec3 uSplitFrom;    // The two colours.
uniform vec3 uSplitTo;
uniform float uSplitAngle;  // Turn of the line between them.

uniform float uTearFrequency;  // Fineness of the torn edge, in cycles per unit.
uniform vec2 uSeed;            // Gives every stone its own torn edge.

out vec4 fragColor;

const float kTau = 6.28318530718;

// How far the torn edge reaches at most.
const float kTearReach = 22.3;

// The light falls from the upper left: the shading runs along this line.
const vec2 kLightFrom = vec2(3.0, -3.0);
const vec2 kLightAxis = vec2(94.0, 106.0);

const vec3 kInnerShadow = vec3(0.192, 0.133, 0.192);
const vec3 kSplitShadow = vec3(0.290, 0.071, 0.039);
const vec3 kDropShadow = vec3(0.204, 0.176, 0.255);

// Distance from the centre of the box to the edge of a stone, at an angle.
//
// The stone is the box with four elliptical corners, like the CSS
// border-radius "a (100-a) b (100-b) / c d (100-d) (100-c)" for
// shape = (a, b, c, d).
float stoneRadius(float angle, vec4 shape) {
  vec2 direction = vec2(cos(angle), sin(angle));
  // Where the ray from the centre leaves the box.
  vec2 exit =
      50.0 + direction * (50.0 / max(abs(direction.x), abs(direction.y)));

  float a = shape.x;
  float b = shape.y;
  float c = shape.z;
  float d = shape.w;
  vec2 centre;
  vec2 radii;
  if (exit.x <= a && exit.y <= c) {
    // Top-left corner.
    centre = vec2(a, c);
    radii = vec2(a, c);
  } else if (exit.x >= a && exit.y <= d) {
    // Top-right.
    centre = vec2(a, d);
    radii = vec2(100.0 - a, d);
  } else if (exit.x >= 100.0 - b && exit.y >= d) {
    // Bottom-right.
    centre = vec2(100.0 - b, d);
    radii = vec2(b, 100.0 - d);
  } else {
    // Bottom-left.
    centre = vec2(100.0 - b, c);
    radii = vec2(100.0 - b, 100.0 - c);
  }

  // Where the ray crosses the ellipse of that corner.
  vec2 start = (50.0 - centre) / radii;
  vec2 ray = direction / radii;
  float qa = dot(ray, ray);
  float qb = 2.0 * dot(start, ray);
  float qc = dot(start, start) - 1.0;
  return (-qb + sqrt(max(0.0, qb * qb - 4.0 * qa * qc))) / (2.0 * qa);
}

// Distance from the centre of the box to the edge of this stone, at an angle.
float outline(float angle) {
  float radius = stoneRadius(angle, uShape)
      + dot(uCalmWaves, cos(uWaveCounts * angle + uCalmShifts))
      + dot(uFlowWaves, cos(uWaveCounts * angle + uFlowShifts));
  if (uAngular > 0.0) {
    radius = mix(radius, stoneRadius(angle - uSpin, uAngularShape), uAngular);
  }
  return radius;
}

// How deep inside the stone a point is. Negative outside.
float depthAt(vec2 point) {
  vec2 fromCentre = point - 50.0;
  float reach = length(fromCentre);
  float angle = reach > 0.0001 ? atan(fromCentre.y, fromCentre.x) : 0.0;
  return outline(angle) - reach;
}

// A pseudo-random direction for a corner of the noise grid.
vec2 gridDirection(vec2 corner) {
  float turn = fract(sin(dot(corner, vec2(12.9898, 78.233))) * 43758.5453);
  return vec2(cos(kTau * turn), sin(kTau * turn));
}

// Smooth noise around zero.
float smoothNoise(vec2 at) {
  vec2 cell = floor(at);
  vec2 inCell = at - cell;
  vec2 blend = inCell * inCell * (3.0 - 2.0 * inCell);
  float topLeft = dot(gridDirection(cell), inCell);
  float topRight =
      dot(gridDirection(cell + vec2(1.0, 0.0)), inCell - vec2(1.0, 0.0));
  float bottomLeft =
      dot(gridDirection(cell + vec2(0.0, 1.0)), inCell - vec2(0.0, 1.0));
  float bottomRight =
      dot(gridDirection(cell + vec2(1.0, 1.0)), inCell - vec2(1.0, 1.0));
  return mix(
      mix(topLeft, topRight, blend.x),
      mix(bottomLeft, bottomRight, blend.x),
      blend.y);
}

// Three layers of noise, each twice as fine and half as strong as the one
// before. Between 0 and 1.
float layeredNoise(vec2 at) {
  float sum = smoothNoise(at)
      + 0.5 * smoothNoise(2.0 * at)
      + 0.25 * smoothNoise(4.0 * at);
  return clamp(0.5 + 0.5 * sum, 0.0, 1.0);
}

// How far the torn edge moves the picture at a point.
vec2 tearAt(vec2 point) {
  if (uAngular <= 0.0) {
    return vec2(0.0);
  }
  vec2 at = point * uTearFrequency + uSeed;
  vec2 noise = vec2(layeredNoise(at), layeredNoise(at + vec2(31.7, 47.3)));
  return kTearReach * uAngular * (noise - 0.5);
}

// Colour of the stone at a point, premultiplied. Transparent outside it.
// [edge] is half the width over which the outline fades out.
vec4 stoneAt(vec2 point, float edge) {
  float cover = smoothstep(-edge, edge, depthAt(point));
  if (cover <= 0.0) {
    return vec4(0.0);
  }

  // From light to shadow.
  float along = clamp(
      dot(point - kLightFrom, kLightAxis) / dot(kLightAxis, kLightAxis),
      0.0,
      1.0);
  vec3 colour = along < 0.65
      ? mix(mix(uTint, vec3(1.0), 0.4), uTint, along / 0.65)
      : mix(uTint, uShade, (along - 0.65) / 0.35);

  if (uSplit > 0.0) {
    vec2 fromCentre = point / 100.0 - 0.5;
    float across =
        cos(uSplitAngle) * fromCentre.x + sin(uSplitAngle) * fromCentre.y + 0.5;
    vec3 halves =
        mix(uSplitFrom, uSplitTo, clamp((across - 0.45) / 0.1, 0.0, 1.0));
    colour = mix(colour, halves, uSplit);
  }

  // A rim of light inside the upper left edge...
  float lit = 1.0 - smoothstep(-2.7, 2.7, depthAt(point - vec2(1.35, 2.7)));
  colour = mix(colour, vec3(1.0), 0.6 * lit);
  // ...and a soft shadow inside the lower right one.
  float dim = 1.0 - smoothstep(-6.8, 6.8, depthAt(point + vec2(2.7, 4.05)));
  colour = mix(colour, kInnerShadow, 0.063 * dim);

  if (uSplit > 0.0) {
    // The two halves have no shading of their own, so it is laid over them.
    vec4 shading = along < 0.55
        ? vec4(1.0, 1.0, 1.0, 0.5 * (1.0 - along / 0.55))
        : vec4(
            mix(vec3(1.0), kSplitShadow, (along - 0.55) / 0.45),
            0.15 * (along - 0.55) / 0.45);
    colour = mix(colour, shading.rgb, shading.a * uSplit);
  }

  if (uFlow > 0.0) {
    float sheen = 0.5 * (1.0 - min(1.0, length(point / 100.0 - uSheen) / 0.38));
    colour = mix(colour, vec3(1.0), sheen * uFlow);
  }

  return vec4(colour, 1.0) * cover;
}

void main() {
  float unitsPerPixel = 100.0 / uSize;
  vec2 point = FlutterFragCoord().xy * unitsPerPixel;

  // The torn edge stretches the picture, so it gets a crisper outline.
  float edge = mix(0.75, 0.4, uAngular) * unitsPerPixel / uPixelRatio;
  vec4 stone = stoneAt(point + tearAt(point), edge);

  // A soft shadow 3 logical pixels below the stone. It follows the torn edge.
  vec2 above = point - vec2(0.0, 3.0 * unitsPerPixel);
  float shadow = 0.15 * smoothstep(
      -4.0 * unitsPerPixel,
      4.0 * unitsPerPixel,
      depthAt(above + tearAt(above)));

  fragColor = stone + vec4(kDropShadow, 1.0) * shadow * (1.0 - stone.a);
}
