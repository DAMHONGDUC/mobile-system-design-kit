import 'gallery_entry.dart';
import 'groups/charts.dart';
import 'groups/feedback.dart';
import 'groups/inputs.dart';
import 'groups/media.dart';
import 'groups/navigation.dart';
import 'groups/overlays.dart';
import 'groups/surfaces.dart';
import 'groups/text_and_buttons.dart';

/// Every component, in the order of the kit's folders. A new component gets its entry here in the same commit.
final List<GalleryGroup> gallery = <GalleryGroup>[textGroup, buttonsGroup, inputsGroup, surfacesGroup, navigationGroup, overlaysGroup, feedbackGroup, chartsGroup, mediaGroup];
