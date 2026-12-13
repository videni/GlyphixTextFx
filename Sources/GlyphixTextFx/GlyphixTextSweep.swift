import QuartzCore

final class GlyphixTextSweep {
    private let mask = CALayer()
    private let highlight = CAGradientLayer()
    private let animationKey = "sweep"

    init() {
        highlight.startPoint = CGPoint(x: 0, y: 0.5)
        highlight.endPoint = CGPoint(x: 1, y: 0.5)
        let clear = CGColor(gray: 0, alpha: 0)
        let opaque = CGColor(gray: 0, alpha: 1)
        highlight.colors = [clear, opaque, opaque, clear]
        highlight.locations = [0, 0.36, 0.64, 1]
        mask.backgroundColor = CGColor(gray: 0, alpha: 0.55)
        mask.addSublayer(highlight)
    }

    func update(on layer: CALayer, textRange: ClosedRange<CGFloat>, duration: CFTimeInterval) {
        if let currentMask = layer.mask, currentMask !== mask { return }
        let width = (textRange.upperBound - textRange.lowerBound) * 0.62
        let frame = CGRect(x: textRange.lowerBound - width / 2, y: 0, width: width, height: layer.bounds.height)
        let current = highlight.animation(forKey: animationKey)
        guard layer.mask !== mask || mask.frame != layer.bounds || highlight.frame != frame
            || current?.duration != duration else { return }

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        mask.frame = layer.bounds
        highlight.frame = frame
        layer.mask = mask
        CATransaction.commit()

        let sweep = CABasicAnimation(keyPath: "position.x")
        // 扫到字行边缘就折返，避免高对比区域完全离开文字。
        sweep.fromValue = textRange.lowerBound
        sweep.toValue = textRange.upperBound
        // 文字宽度改变时沿用起点时间，保持当前扫光方向和相位。
        let startTime = current.flatMap { $0.duration == duration ? $0.beginTime : nil }
        sweep.beginTime = startTime ?? highlight.convertTime(CACurrentMediaTime(), from: nil)
        sweep.duration = duration
        sweep.autoreverses = true
        sweep.repeatCount = .infinity
        sweep.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        highlight.add(sweep, forKey: animationKey)
    }

    func remove(from layer: CALayer) {
        highlight.removeAnimation(forKey: animationKey)
        if layer.mask === mask { layer.mask = nil }
    }
}
