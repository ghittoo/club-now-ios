//
//  TermsAndConditionsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct TermsAndConditionsView: View {
    var body: some View {
        List{
            VStack(alignment: .leading){
                Text("Data management").fontWeight(.semibold)
                
                Text("Lorem ipsum dolor sit amet consectetur adipisicing elit. Eius pariatur, perspiciatis omnis doloribus, quod, libero amet temporibus soluta quam explicabo tempore laudantium at architecto. Earum harum neque quae est amet suscipit sequi porro ipsum voluptatibus ipsam? Nam cupiditate eveniet ipsum placeat, laborum, libero autem vero porro laboriosam maiores excepturi distinctio sapiente doloremque odit illo? Illum aliquid quia enim consectetur nobis libero praesentium beatae eius dicta dolore minima, odio autem, in at quos vero veritatis reprehenderit corporis sequi velit adipisci. Soluta error quibusdam, vel, fugiat corrupti quos saepe quia numquam reprehenderit corporis illum, excepturi ipsam quisquam. Repellat totam consectetur perspiciatis expedita?")
                    .foregroundStyle(.secondary)
                    .font(.callout)
                    .padding(.top, 1)
            }
        
            VStack(alignment: .leading){
                Text("Data processing").fontWeight(.semibold)
                
                Text("Lorem ipsum dolor sit amet consectetur adipisicing elit. Eius pariatur, perspiciatis omnis doloribus, quod, libero amet temporibus soluta quam explicabo tempore laudantium at architecto. Earum harum neque quae est amet suscipit sequi porro ipsum voluptatibus ipsam? Nam cupiditate eveniet ipsum placeat, laborum, libero autem vero porro laboriosam maiores excepturi distinctio sapiente doloremque odit illo? Illum aliquid quia enim consectetur nobis libero praesentium beatae eius dicta dolore minima, odio autem, in at quos vero veritatis reprehenderit corporis sequi velit adipisci. Soluta error quibusdam, vel, fugiat corrupti quos saepe quia numquam reprehenderit corporis illum, excepturi ipsam quisquam. Repellat totam consectetur perspiciatis expedita?")
                    .foregroundStyle(.secondary)
                    .font(.callout)
                    .padding(.top, 1)
            }
            
            VStack(alignment: .leading){
                Text("Personal information request").fontWeight(.semibold)
                
                Text("Lorem ipsum dolor sit amet consectetur adipisicing elit. Eius pariatur, perspiciatis omnis doloribus, quod, libero amet temporibus soluta quam explicabo tempore laudantium at architecto. Earum harum neque quae est amet suscipit sequi porro ipsum voluptatibus ipsam? Nam cupiditate eveniet ipsum placeat, laborum, libero autem vero porro laboriosam maiores excepturi distinctio sapiente doloremque odit illo? Illum aliquid quia enim consectetur nobis libero praesentium beatae eius dicta dolore minima, odio autem, in at quos vero veritatis reprehenderit corporis sequi velit adipisci. Soluta error quibusdam, vel, fugiat corrupti quos saepe quia numquam reprehenderit corporis illum, excepturi ipsam quisquam. Repellat totam consectetur perspiciatis expedita?")
                    .foregroundStyle(.secondary)
                    .font(.callout)
                    .padding(.top, 1)
            }
        }
        .navigationTitle("Terms and conditions")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(.primary)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    TermsAndConditionsView()
}
