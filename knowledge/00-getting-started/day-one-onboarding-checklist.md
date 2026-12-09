# Day one — what a new DOE QA person does

Use this when someone joins Team Ravens (or Team White) to test the Digital Onboarding Experience. The system list comes from the Team White page [Onboarding Project: Access and Application Testing References](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Onboarding-Project-Access-and-Application-Testing-References-380127076.aspx). Ticket text for Swapnil is in [day-one-access-and-tickets.md](day-one-access-and-tickets.md).

Rules: QA and DEV only. Do not open production links. Do not put shared passwords in git, chat, or tickets.

## 1. Machine and network

| Step | Done when |
| --- | --- |
| Corporate laptop, Ascensus account, Microsoft Authenticator | You can sign in to Windows and to Outlook |
| Local admin, if you must install tools | Service desk admin request is approved (Swapnil: ticket 1638036) |
| Netskope Client installed | Right-click the Netskope icon. **Internet Security** and **Private Access** both show a green check |
| Cisco AnyConnect | Disconnected. Windows VPN was disabled on 11 November 2026. If you are docked in the office, Private Access may stay off on purpose |
| Private Access greyed out while you are remote | File the NPA ticket in the access doc. There is no shared service account and no published AD group |

## 2. Tools (install after local admin)

| Tool | Why | Swapnil, 2026-11-11 |
| --- | --- | --- |
| Cursor or Visual Studio | Read and run the Onboarding solution | Cursor installed. Visual Studio not installed |
| Git | Clone repos | Git 2.56 installed |
| SQL Server Management Studio | Connect to `Msvc_Onboarding` | Not installed |
| .NET SDK matching the Onboarding solution | Build | Not confirmed |
| NuGet sources from section 9 of the access page | Restore packages | Waiting on Visual Studio |

## 3. Accounts to request

File these as separate tickets. Details and catalog item numbers are in the access doc.

| Access | Environment | Needed to |
| --- | --- | --- |
| SQL Server `Msvc_Onboarding` | QA `RDRE1-QDBBEC02,5100` and DEV `RDRE1-DDBBE01,2895` | See and clean up onboarding rows |
| Sybase `bps_test` (and `bps_dev` if you debug in DEV) | QA / DEV | Confirm ARK tables after Setup Plan API |
| ARK web | `ark-qa`, `ark-dev` | See the plan in the ARK UI |
| Cliff | QA | Confirm documents stored in EDMS |
| Chorus | BETA | Confirm the work item Chorus received |
| Newport Test Boss and partner dashboard | Test / QA | Sponsor and partner side of the flow |
| DCA internal associate | QA | Partner dashboard after onboarding |
| TFS `Onboarding` and `DCA` repos, test plans | — | Code and test suites |
| TeamCity and Octopus, Onboarding project | — | Builds and deploys |
| Figma Unqork project | — | UI flows. Ask Franklin Zabala |
| Unqork user on `retsupport-qax` | QA | Your own login. Do not use the shared harness password |
| Time tracking | The tool the team actually uses (older pages say TrakIT; confirm with the Scrum Master) | Log the sprint |

TFS access for Swapnil was already granted.

## 4. Read and bookmark

1. [What DOE is](../team-ravens/02-doe-product/01-what-is-doe.md) and the [QA link matrix](../team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md).
2. Team White Useful Links and the DOE Product Links page (section 4 of the access page).
3. Test Results folder and the TFS test plans named in section 5 of the access page.
4. Playwright notes for Group 1 and the Group 2 suite path in section 6.

## 5. Prove access before writing tests

| Check | Pass looks like |
| --- | --- |
| A Group 1 QA landing page (for example Victory) | Partner page loads. Do not submit a real plan |
| Test Boss | You can open Test Sponsor in Test |
| Cliff QA | Login page or home loads |
| SSMS to the QA SQL server | You can open `Msvc_Onboarding` |
| TeamCity Onboarding project | You can see builds |
| Figma | The onboarding project opens |

## 6. Then start the work

- Agree the quality list with the Scrum Master (defects, regression, what LogRocket is allowed to record).
- Run the existing Group 1 Playwright suite before adding new tests.
- Keep notes in `retirement/team-ravens/`. Do not leave loose files in the repo root.
