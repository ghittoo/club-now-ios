//
//  ResendVerificationCodeButtonView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/09/25.
//

import SwiftUI

struct ResendVerificationCodeButtonView: View {
    let action: () async -> Void
    
    @State private var timeRemaining = resendVerificationCodeInterval
    @State private var timerActive = false
    @State private var timer: Timer?
    
    var body: some View {
        Button{
            Task{
                await action()
                startTimer()
            }
            
        } label: {
            if timerActive {
                Text("Send again in \(timeRemaining) seconds")
            } else {
                Label("Resend code", systemImage: "arrow.clockwise")
            }
        }
        .disabled(timerActive)
    }
    
    private func startTimer() {
        timerActive = true
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
                
            } else {
                timerActive = false
                timer?.invalidate()
                timer = nil
                timeRemaining = resendVerificationCodeInterval
            }
        }
        
    }
}

#Preview {
    ResendVerificationCodeButtonView(
        action: { () async -> Void in print("Verification code sent") },
    )
}
