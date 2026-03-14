# 📱 Instagram Clone - Pixel Perfect Feed

A meticulously crafted Flutter application that replicates Instagram's Home Feed with obsessive attention to detail, smooth animations, and advanced touch interactions.

## 🎯 Project Overview

This project demonstrates advanced Flutter UI/UX skills by creating a pixel-perfect replica of Instagram's current Home Feed. Every spacing, animation, and interaction has been carefully implemented to match the original app's behavior.

## ✨ Key Features

### 🎨 Visual Fidelity
- **Pixel-Perfect UI**: Exact replication of Instagram's Home Feed including top bar, stories tray, and post feed
- **Typography & Spacing**: Precise font weights, sizes, and padding matching Instagram's design system
- **Icon Accuracy**: Correctly scaled icons with proper visual hierarchy

### 🚀 Advanced Interactions
- **Pinch-to-Zoom**: Smooth image scaling with overlay effect and animated return to original position
- **Carousel Posts**: Horizontal scrolling with synchronized dot indicators for multi-image posts
- **Stateful Interactions**: 
  - Heart (Like) button with toggle animation
  - Bookmark (Save) button with state persistence
  - Custom Snackbar notifications for unimplemented features

### 📊 Performance & Architecture
- **Clean Architecture**: Separation of concerns with organized folder structure
- **State Management**: Riverpod for efficient state management and dependency injection
- **Memory Optimization**: Cached network images with proper memory and disk caching
- **Smooth Scrolling**: Jank-free infinite scroll with lazy loading

### 🔄 Data Management
- **Mock Data Layer**: PostRepository with Stream-based data flow
- **Loading States**: Beautiful shimmer effects during 1.5-second simulated network delay
- **Infinite Scroll**: Automatic pagination when user is 2 posts away from bottom
- **Error Handling**: Graceful fallbacks for failed network images

## 🏗️ Architecture

```
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
├── features/
│   ├── feed/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── presentation/
│   │   │   ├── providers/
│   │   │   └── widgets/
│   │   └── domain/
│   └── stories/
└── shared/
    └── widgets/
```

### State Management Choice: Riverpod

**Why Riverpod?**
- **Type Safety**: Compile-time safety with no runtime exceptions
- **Testability**: Easy to mock and test providers
- **Performance**: Automatic disposal and efficient rebuilds
- **Developer Experience**: Excellent debugging tools and hot reload support
- **Scalability**: Clean dependency injection without BuildContext

## 🛠️ Technical Implementation

### Dependencies
```yaml
dependencies:
  flutter_riverpod: ^2.4.9    # State management
  cached_network_image: ^3.4.1 # Image caching
  shimmer: ^3.0.0             # Loading animations
  google_fonts: ^6.1.0        # Typography
  lucide_icons_flutter: ^1.0.0 # Icons
```

### Key Components
- **PostRepository**: Handles data fetching with simulated network delays
- **InfiniteScrollController**: Manages pagination and loading states
- **PinchZoomOverlay**: Custom widget for image zoom interactions
- **ShimmerLoader**: Skeleton loading states for better UX
- **CarouselIndicator**: Synchronized dot indicators for image carousels

## 🎬 Demo Features

The application showcases:
1. **Shimmer Loading**: Elegant skeleton screens during data fetch
2. **Infinite Scrolling**: Seamless pagination with 10 posts per page
3. **Pinch-to-Zoom**: Interactive image scaling with smooth animations
4. **Toggle Interactions**: Like and save buttons with visual feedback
5. **Carousel Navigation**: Multi-image posts with dot indicators
6. **Error States**: Graceful handling of network failures

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.10.1)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/instagram_clone.git
   cd instagram_clone
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (12.0+)
- ✅ Web (Chrome, Safari, Firefox)

## 🎯 Performance Optimizations

- **Image Caching**: Efficient memory and disk caching with `cached_network_image`
- **Lazy Loading**: Posts loaded on-demand to reduce initial load time
- **Widget Optimization**: Const constructors and efficient rebuilds
- **Memory Management**: Proper disposal of controllers and streams

## 🔧 Configuration

### Network Images
The app uses high-quality public URLs for images. No assets are bundled in `pubspec.yaml` to demonstrate real-world network image handling.

### Customization
- Modify `core/theme/` for styling changes
- Update `features/feed/data/repositories/` for different data sources
- Adjust `core/constants/` for app-wide configurations

## 📋 Project Structure Highlights

- **Clean Architecture**: Clear separation between data, domain, and presentation layers
- **Feature-First**: Organized by features rather than technical layers
- **Reusable Components**: Shared widgets for consistent UI patterns
- **Type Safety**: Strong typing throughout the application

## 🎨 Design System

- **Colors**: Instagram's exact color palette
- **Typography**: System fonts with proper weights and sizes
- **Spacing**: 8px grid system for consistent layouts
- **Animations**: Smooth transitions matching Instagram's feel

## 🚨 Known Limitations

- Comments and sharing functionality show placeholder Snackbars
- Stories are static (no video playback)
- User profiles are mock data
- No authentication system

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Instagram for the original design inspiration
- Flutter team for the amazing framework
- Riverpod team for excellent state management
- Open source community for the packages used

---

**Note**: This is a demonstration project created for educational purposes. It is not affiliated with Instagram or Meta.
