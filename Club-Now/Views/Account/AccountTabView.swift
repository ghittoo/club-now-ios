//
//  AccountView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

enum AuthNavigation: Hashable {
    case login
    case resetPassword
    case userRegister
    case ownerRegister
}

enum MoreNavigation: Hashable {
    case aboutUs
    case specialDedication
    case whoWeAre
    
    case support
    case contactUs
    case faqs
    
    case legal
    case privacyPolicy
    case termsAndConditions
}

enum AccountNavigation: Hashable{
    case accountTabView
    
    case guestPage
    case ownerPage
}

enum UserNavigation: Hashable{
    case userPage
    case register
    case setProfilePicture
    
    case favorites
    case reviews
    
    case userSettings
    case editPersonalInformation
    case editProfilePicture
    case editEmail
    case editPassword
    case deleteAccount
}

struct AccountTabView: View {
    @Environment(AuthManager.self) private var authManager
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path){
            Group{
                switch authManager.accountStatus?.role{
                    case 0:
                        UserView()
                    
                    case 1:
                        OwnerView()
                    
                    default:
                        GuestView()
                }
            }
            .task{ await authManager.check() }
            .navigationDestination(for: AuthNavigation.self) { value in
                switch value {
                    case .login:
                        LoginView(path: $path)

                    case .resetPassword:
                        ResetPasswordView(path: $path)
                    
                    case .userRegister:
                        UserRegisterView(path: $path)

                    case .ownerRegister:
                        LoginView(path: $path)
                }
            }
            .navigationDestination(for: AccountNavigation.self) { value in
                switch value {
                    case .accountTabView:
                        AccountTabView()
                        
                    case .guestPage:
                        GuestView()
                                
                    case .ownerPage:
                        OwnerView()
                }
            }
            .navigationDestination(for: UserNavigation.self) { value in
                switch value {
                    case .userPage:
                        UserView()
                    
                    case .register:
                        UserRegisterView(path: $path)
                    
                    case .setProfilePicture:
                        SetProfilePictureView(path: $path)
                    
                    case .favorites:
                        FavoritesView()
                    
                    case .reviews:
                        UserReviewsView()
                    
                    case .userSettings:
                        UserSettingsView()
                    
                    case .editPersonalInformation:
                        EditPersonalInformationView(path: $path)
                    
                    case .editProfilePicture:
                        EditProfilePictureView(path: $path)

                    case .editEmail:
                        EditEmailView(path: $path)
                    
                    case .editPassword:
                        EditPasswordView(path: $path)
                    
                    case .deleteAccount:
                        DeleteAccountView(path: $path)
                }
            }
            .navigationDestination(for: MoreNavigation.self) { value in
                switch value {
                    case .aboutUs:
                        AboutUsView()
                    
                    case .specialDedication:
                        SpecialDedicationView()
                    
                    case .whoWeAre:
                        WhoWeAreView()
                    
                    case .support:
                        SupportView()
                
                    case .contactUs:
                        ContactUsView()
                    
                    case .faqs:
                        FAQsView()
                    
                    case .legal:
                        LegalView()
                    
                    case .privacyPolicy:
                        PrivacyPolicyView()
                    
                    case .termsAndConditions:
                        TermsAndConditionsView()
                }
            }
        }
        
    }
}

#Preview {
    AccountTabView()
        .environment(AuthManager())
}
