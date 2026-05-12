# SilentVoix — Flutter UI/UX Design Specification
## Platform
- Flutter
- Windows 11 development environment
- Mobile-first responsive design
- Focus on UX demo quality, not backend functionality
- Use mock data only
- Modern accessibility-focused interface

---

# Project Overview

SilentVoix is an AI-powered sign language translation glove system designed to help deaf and mute users communicate naturally.

The demo application should simulate:
- Real-time gesture recognition
- Speech/text output
- Conversation history
- AI interpretation confidence
- Device connectivity
- Emergency communication flow

This is NOT a production system yet.
The goal is to create a highly polished UI/UX prototype for demonstration next Sunday.

---

# Design Philosophy

The app should feel:
- Minimal
- Premium
- Human-centered
- Assistive
- Calm
- Futuristic but practical

Inspiration:
- Tesla UI
- Apple Health
- Notion minimalism
- Samsung OneUI accessibility
- Modern healthcare dashboards

Avoid:
- Clutter
- Overly technical interfaces
- Cyberpunk aesthetics
- Complex navigation

---

# Core UX Goal

The audience should immediately understand:
> “This glove helps people communicate naturally.”

The demo should emotionally resonate before showcasing technical capability.

---

# App Structure

## Main Screens

### 1. Splash Screen
Purpose:
- Brand introduction

Elements:
- SilentVoix logo
- Soft animated pulse
- Tagline:
  "Breaking Communication Barriers"

Animation:
- Fade in logo
- Smooth transition to onboarding

---

### 2. Onboarding Screen
Purpose:
- Explain product simply

Pages:
1. Wear the glove
2. Perform gestures
3. AI translates into speech/text
4. Communicate naturally

UI:
- Large illustrations
- Very little text
- Smooth swipe animations

Button:
- "Start Experience"

---

### 3. Home Dashboard (MAIN SCREEN)
This is the centerpiece of the demo.

Sections:

#### Top Header
- User avatar
- Greeting:
  "Good Morning"
- Device connection indicator

#### Live Translation Card
Large central card displaying:
- Current recognized sign
- Converted speech/text
- Confidence percentage
- Animated waveform

Mock examples:
- “Hello”
- “I need assistance”
- “Thank you”
- “Can you help me?”

Animation:
- Text transitions smoothly
- Pulse while “listening”

#### Glove Status Panel
Show:
- Battery %
- Bluetooth connected
- Sensor status
- AI active

Use modern cards.

#### Quick Actions
Buttons:
- Start Translation
- Voice Playback
- Emergency Mode
- Save Conversation

#### Recent Conversations
List of previous translated phrases.

Mock timestamps:
- 2 mins ago
- Yesterday
- Morning Session

---

### 4. Real-Time Translation Screen
Most important UX showcase.

Layout:
- Large animated hand visualization
- Incoming gesture visualization
- Real-time translated text
- AI confidence meter
- Audio playback button

UX Priority:
The user must FEEL real-time interaction.

Mock flow:
Gesture detected →
AI processing animation →
Text appears →
Speech playback animation

Add:
- Haptic-inspired visual feedback
- Smooth transitions
- Breathing animations

---

### 5. Emergency Assistance Screen
Purpose:
Show accessibility/social impact.

Large emergency cards:
- “Need Medical Help”
- “Need Assistance”
- “Call Family”
- “Share Location”

UI:
- Extremely simple
- High contrast
- One-tap interaction

---

### 6. Conversation History
Modern chat-style layout.

Features:
- Saved translations
- Date grouping
- Playback option
- Search bar

Mock conversation:
User Sign:
> "Where is the hospital?"

AI Speech:
> "Where is the hospital?"

---

### 7. Device Management Screen
Display:
- Connected glove
- Firmware version
- Battery health
- Sensor calibration

Include:
- Beautiful glove illustration
- Animated connection state

---

# Visual Design System

## Color Palette

Primary:
- Deep Indigo
- Soft Blue
- White

Accent:
- Cyan
- Emerald green for success
- Soft red for alerts

Background:
- Very light gray or dark adaptive mode

---

# Typography

Use:
- Inter
or
- SF Pro equivalent

Style:
- Large readable headers
- Accessibility-first sizing
- Clean spacing

---

# Animations

VERY IMPORTANT.

The app must feel alive.

Use:
- Fade transitions
- Micro interactions
- Smooth scaling
- Breathing pulse
- Animated gradients
- Real-time waveform animations

Avoid:
- Heavy flashy animations
- Laggy effects

---

# Flutter Technical Direction

## Recommended Packages

Use:
- go_router
- flutter_animate
- lottie
- riverpod
- google_fonts
- fl_chart
- glassmorphism
- animated_bottom_navigation_bar

---

# Architecture

Use clean architecture:
- presentation/
- core/
- widgets/
- mock/
- models/

Use mock services only.

NO real backend yet.

---

# Mock Data Examples

## Translation Examples

[
  "Hello",
  "Thank you",
  "Please help me",
  "I need water",
  "Where is my family?",
  "Good morning"
]

Confidence:
- 91%
- 94%
- 87%

Battery:
- 82%

---

# UI Components To Design

## Custom Widgets
- Animated translation card
- AI confidence ring
- Live waveform
- Gesture visualization
- Accessibility buttons
- Smart status cards

---

# Accessibility Requirements

VERY IMPORTANT.

Include:
- Large touch targets
- High contrast support
- Smooth readability
- Voice feedback buttons
- Minimal cognitive overload

The product is assistive technology.
The UI should reflect empathy.

---

# Demo Flow (IMPORTANT)

The demo should feel cinematic.

Suggested presentation flow:

1. Splash animation
2. Quick onboarding
3. Home dashboard
4. Start live translation
5. Show gesture recognition
6. AI translates phrase
7. Voice playback animation
8. Show emergency feature
9. End with accessibility impact message

---

# Final Goal

The audience should say:
> “This already feels like a real product.”

Focus heavily on:
- polish
- motion
- accessibility
- emotional experience
- clean UI

Backend logic is NOT important for this demo.

Prioritize:
UX > Features

---

# Deliverables

Generate:
- Full Flutter UI implementation
- Reusable components
- Responsive layouts
- Mock services
- Beautiful animations
- Clean architecture
- Demo-ready experience

The generated code should compile and run immediately on Windows 11 Flutter environment.
