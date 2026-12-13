import 'package:wiro/src/model/wiro_file_input.dart';
import 'package:wiro/src/model/wiro_identifier.dart';
import 'package:wiro/src/model/wiro_json.dart';
import 'package:wiro/src/model/wiro_model_request.dart';

/// Output resolution tier accepted by [WiroGptImage26SunburstRequest].
///
/// Wire values were taken from the `openai/gpt-image-2-6-sunburst` schema
/// on 2026-12-13.
enum WiroGptImage26SunburstResolution {
  /// 1K output.
  r1k('1k'),

  /// 2K output.
  r2k('2k'),

  /// 4K output.
  r4k('4k');

  /// Creates a resolution with its Wiro wire value.
  const WiroGptImage26SunburstResolution(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Aspect ratio accepted by [WiroGptImage26SunburstRequest].
enum WiroGptImage26SunburstRatio {
  /// Square 1:1.
  square('1:1'),

  /// Landscape 3:2.
  landscape3x2('3:2'),

  /// Portrait 2:3.
  portrait2x3('2:3'),

  /// Standard 4:3.
  standard4x3('4:3'),

  /// Portrait 3:4.
  portrait3x4('3:4'),

  /// Landscape 16:9.
  landscape16x9('16:9'),

  /// Portrait 9:16.
  portrait9x16('9:16');

  /// Creates an aspect ratio with its Wiro wire value.
  const WiroGptImage26SunburstRatio(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Output image quality accepted by [WiroGptImage26SunburstRequest].
enum WiroGptImage26SunburstQuality {
  /// Low quality; cheapest tier.
  low('low'),

  /// Medium quality.
  medium('medium'),

  /// High quality.
  high('high'),

  /// Extra high quality.
  xhigh('xhigh'),

  /// Maximum quality; most expensive tier.
  max('max');

  /// Creates a quality with its Wiro wire value.
  const WiroGptImage26SunburstQuality(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Background setting accepted by [WiroGptImage26SunburstRequest].
enum WiroGptImage26SunburstBackground {
  /// Provider-selected background.
  auto('auto'),

  /// Transparent background. Needs PNG or WebP output; JPEG output
  /// switches to PNG.
  transparent('transparent'),

  /// Opaque background.
  opaque('opaque');

  /// Creates a background setting with its Wiro wire value.
  const WiroGptImage26SunburstBackground(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Output format accepted by [WiroGptImage26SunburstRequest].
enum WiroGptImage26SunburstOutputFormat {
  /// PNG output.
  png('png'),

  /// JPEG output. This is the model default.
  jpeg('jpeg'),

  /// WebP output.
  webp('webp');

  /// Creates an output format with its Wiro wire value.
  const WiroGptImage26SunburstOutputFormat(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Planning depth accepted by [WiroGptImage26SunburstRequest].
///
/// Lower values suit focused edits; higher values help dense text and
/// complex layouts. The setting does not change the price.
enum WiroGptImage26SunburstComplexity {
  /// Light planning for focused edits.
  low('low'),

  /// Medium planning.
  medium('medium'),

  /// Deep planning. This is the model default.
  high('high');

  /// Creates a complexity level with its Wiro wire value.
  const WiroGptImage26SunburstComplexity(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Content moderation level accepted by [WiroGptImage26SunburstRequest].
enum WiroGptImage26SunburstModeration {
  /// Provider-selected moderation level.
  auto('auto'),

  /// Low moderation level.
  low('low');

  /// Creates a moderation level with its Wiro wire value.
  const WiroGptImage26SunburstModeration(this.apiValue);

  /// Value sent to the Wiro API.
  final String apiValue;
}

/// Typed request for the `openai/gpt-image-2-6-sunburst` image model.
///
/// Field constraints mirror the model schema published by Wiro on
/// 2026-12-13.
final class WiroGptImage26SunburstRequest implements WiroModelRequest {
  /// Creates a GPT Image 2.6 Sunburst generation or edit request.
  ///
  /// [prompt], [resolution], [ratio], [quality], and [samples] are
  /// required; the rest falls back to the model's server-side default
  /// when omitted.
  ///
  /// ```dart
  /// const WiroGptImage26SunburstRequest(
  ///   prompt: 'A studio product shot of a ceramic mug',
  ///   resolution: WiroGptImage26SunburstResolution.r1k,
  ///   ratio: WiroGptImage26SunburstRatio.square,
  ///   quality: WiroGptImage26SunburstQuality.low,
  ///   samples: 1,
  /// );
  /// ```
  const WiroGptImage26SunburstRequest({
    required this.prompt,
    required this.resolution,
    required this.ratio,
    required this.quality,
    required this.samples,
    this.inputImages,
    this.inputImageMasks,
    this.inputImageMarkups,
    this.complexity,
    this.background,
    this.outputFormat,
    this.outputCompression,
    this.moderation,
  }) : assert(prompt != '', 'prompt cannot be empty'),
       assert(prompt.length <= 32000, 'prompt cannot exceed 32000 characters'),
       assert(
         samples >= 1 && samples <= 10,
         'samples must be between 1 and 10',
       ),
       assert(
         outputCompression == null ||
             (outputCompression >= 0 && outputCompression <= 100),
         'outputCompression must be between 0 and 100',
       );

  /// Text description of the desired image or edit; at most 32,000
  /// characters.
  final String prompt;

  /// Output resolution tier.
  final WiroGptImage26SunburstResolution resolution;

  /// Aspect ratio of the output image.
  final WiroGptImage26SunburstRatio ratio;

  /// Output image quality.
  final WiroGptImage26SunburstQuality quality;

  /// Number of images to generate; 1 to 10.
  final int samples;

  /// Optional input image URLs to edit, up to 16.
  final List<WiroFileInput>? inputImages;

  /// Optional mask image URLs defining areas to edit; requires
  /// [inputImages].
  final List<WiroFileInput>? inputImageMasks;

  /// Optional markup overlay URLs: a transparent image with marks (a
  /// circle, an arrow) showing where the change should go; requires
  /// [inputImages].
  final List<WiroFileInput>? inputImageMarkups;

  /// Optional planning depth. Defaults to high on the server.
  final WiroGptImage26SunburstComplexity? complexity;

  /// Optional background setting.
  final WiroGptImage26SunburstBackground? background;

  /// Optional output format. Defaults to JPEG on the server.
  final WiroGptImage26SunburstOutputFormat? outputFormat;

  /// Optional compression level (0-100) for JPEG or WebP output.
  /// Defaults to 100 on the server.
  final int? outputCompression;

  /// Optional content moderation level.
  final WiroGptImage26SunburstModeration? moderation;

  @override
  WiroModelId get model => WiroModelId('openai', 'gpt-image-2-6-sunburst');

  @override
  WiroJson toJson() {
    return {
      'prompt': prompt,
      'resolution': resolution.apiValue,
      'ratio': ratio.apiValue,
      'quality': quality.apiValue,
      'samples': samples,
      'inputImage': ?inputImages?.map((file) => file.wireValue).toList(),
      'inputImageMask': ?inputImageMasks
          ?.map((file) => file.wireValue)
          .toList(),
      'inputImageMarkup': ?inputImageMarkups
          ?.map((file) => file.wireValue)
          .toList(),
      'complexity': ?complexity?.apiValue,
      'background': ?background?.apiValue,
      'outputFormat': ?outputFormat?.apiValue,
      'outputCompression': ?outputCompression,
      'moderation': ?moderation?.apiValue,
    };
  }
}
