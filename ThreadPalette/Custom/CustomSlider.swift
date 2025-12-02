import SwiftUI

struct CustomSlider: View {
    @Binding var value: Int
    var range: ClosedRange<Int> = 1...10

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let totalSteps = Double(range.upperBound - range.lowerBound)

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color("whiteMain"))
                    .frame(height: 10)
                Capsule()
                    .fill(Color("accentMain"))
                    .frame(width: CGFloat(Double(value - range.lowerBound) / totalSteps) * width, height: 10)
                Circle()
                    .fill(Color("accentMain"))
                    .frame(width: 18, height: 18)
                    .offset(x: CGFloat(Double(value - range.lowerBound) / totalSteps) * width - 9)
                    .gesture(
                        DragGesture()
                            .onChanged { gesture in
                                let percent = min(max(0, gesture.location.x / width), 1)
                                let newValue = (percent * totalSteps).rounded() + Double(range.lowerBound)
                                value = Int(min(max(Double(range.lowerBound), Double(newValue)), Double(range.upperBound)))
                            }
                    )
            }
        }
        .frame(height: 20)
    }
}

