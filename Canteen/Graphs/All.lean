import Canteen.Core.Graphs
import Canteen.Examples.RuleXStatute
import Canteen.Examples.ToySeries
import Canteen.ITA.S54.SuperficialLossStatute
import Canteen.ITA.S54.Timeline
import Canteen.ITA.S40.LossDenialStatute
import Canteen.ITA.S40.Paragraph40_2_g
import Canteen.ITA.S251_1.Affiliation
import Canteen.Transactions.SpouseRepurchase
import Canteen.Transactions.SiblingAndLateRepurchase
import Canteen.Transactions.TfsaContribution
import Canteen.Transactions.HoldcoRepurchase
import Canteen.ITA.S251_1.AffiliatedPersons
import Canteen.ITA.S251.RelatedPersons
import Canteen.ITA.S251.Amalgamation
import Canteen.ITA.S40.SuspendedLoss
import Canteen.ITA.S50.BadDebtPersonalUse
import Canteen.ITA.S40.ShareToAffiliate
import Canteen.ITA.S40.RelatedDebt
import Canteen.ITA.S40.PrincipalResidence
import Canteen.ITA.S73.SpousalRollover
import Canteen.ITA.S70.Death
import Canteen.ITA.S74.Attribution
import Canteen.ITA.S45.ChangeInUse
import Canteen.ITA.S85.TransferToCorporation
import Canteen.ITA.S84_1.SurplusStripping
import Canteen.ITA.S110_6.CapitalGainsDeduction
import Canteen.ITA.S251_2.LossRestrictionEvent
import Canteen.ITA.S74.IncomeAttribution
import Canteen.ITA.S55.IntercorporateDividends
import Canteen.ITA.S86.ShareExchange
import Canteen.ITA.S44.ReplacementProperty
import Canteen.ITA.S186.Connected
import Canteen.ITA.S88.WindingUp
import Canteen.ITA.S15.ShareholderLoans
import Canteen.ITA.S89.GeneralRateIncomePool
import Canteen.ITA.S127_5.MinimumTax
import Canteen.ITA.S20.InterestDeductibility
import Canteen.ITA.S118_2.MedicalExpenses
import Canteen.ITA.S118_3.Disability
import Canteen.ITA.S60_03.PensionSplitting
import Canteen.ITA.S180_2.OasRecovery
import Canteen.ITA.S84.PaidUpCapitalIncrease
import Canteen.ITA.S118_7.EmploymentCredits
import Canteen.ITA.S117_1.YearAmounts
import Canteen.ITA.S118_01.SmallCredits
import Canteen.ITA.S118_5.Tuition
import Canteen.ITA.S56.Support
import Canteen.ITA.S63.ChildCare
import Canteen.ITA.S62.MovingExpenses
import Canteen.ITA.S6.StandbyCharge
import Canteen.ITA.S112.StopLoss
import Canteen.ITA.S84.WindingUpDividend
import Canteen.ITA.S15.ShareholderBenefit
import Canteen.ITA.S44_1.SmallBusinessRollover
import Canteen.ITA.S46.PersonalUse
import Canteen.ITA.S7.StockOptions
import Canteen.ITA.S110_1.CorporateDonations
import Canteen.ITA.S111.NonCapitalLoss
import Canteen.ITA.S125.BusinessLimit
import Canteen.ITA.S256.Associated
import Canteen.ITA.S67_1.MealsEntertainment
import Canteen.ITA.S20.FinancingExpenses
import Canteen.ITA.S18.WorkSpace
import Canteen.ITA.S20.DoubtfulDebts
import Canteen.ITA.S20.AdvancePayments
import Canteen.ITA.S20.InstalmentSales
import Canteen.ITA.S18.PrepaidExpenses
import Canteen.ITA.S18.ThinCapitalization
import Canteen.ITA.S212.Withholding
import Canteen.ITA.S216.RentalElection
import Canteen.ITA.S116.Purchaser
import Canteen.ITA.S248.TaxableCanadianProperty
import Canteen.ITA.S128_1.Emigration
import Canteen.ITA.S118_62.StudentLoanInterest
import Canteen.ITA.S75.ReversionaryTrust
import Canteen.ITA.S107.TrustDistribution
import Canteen.ITA.S104.TwentyOneYear
import Canteen.ITA.S104.TrustIncome
import Canteen.ITA.S146_01.HomeBuyersPlan
import Canteen.ITA.S146_6.FirstHomeSavings
import Canteen.ITA.S146.RRSP
import Canteen.ITA.S146_3.RRIFMinimum
import Canteen.ITA.S13.CapitalCostAllowance
import Canteen.ITA.S13.PassengerVehicles
import Canteen.ITA.Reg4301.PrescribedRate
import Canteen.ITA.S122_7.WorkersBenefit
import Canteen.ITA.S122_5.GstCredit
import Canteen.ITA.S96.Partnership
import Canteen.ITA.S96.TransferToPartnership
import Canteen.ITA.S100.PartnershipInterestSale
import Canteen.ITA.S55.SafeIncome
import Canteen.ITA.S55.Butterfly
import Canteen.ITA.S98.PartnershipWindUp
import Canteen.ITA.S98.ResidualInterest
import Canteen.ITA.S85.PartnershipToCorporation
import Canteen.ITA.S111.LossRestriction
import Canteen.ITA.S100.InterestDisposition
import Canteen.ITA.S87.AmalgamationContinuity
import Canteen.ITA.S184.ExcessiveElection
import Canteen.ITA.S83.CapitalDividendRules
import Canteen.ITA.S88.WindingUpCanadian
import Canteen.ITA.S212.NonResidentSurplusStripping
import Canteen.ITA.S20.LostSource
import Canteen.ITA.S15.BenefitRules
import Canteen.ITA.S56.IndirectBenefits
import Canteen.ITA.S56.ThirdPartySupport
import Canteen.ITA.S13.BuildingAndLand
import Canteen.ITA.S13.ChangeOfUse
import Canteen.ITA.S13.ReplacementDepreciable
import Canteen.ITA.S248.EligibleAmount
import Canteen.ITA.S118_1.GiftDesignation
import Canteen.ITA.S118_1.GiftsOnDeath
import Canteen.ITA.S118_1.NonQualifyingSecurities
import Canteen.ITA.S118_1.OptionsToDonees
import Canteen.ITA.S118_1.ReturnedProperty
import Canteen.ITA.S118_1.GiftRules
import Canteen.ITA.S118_2.MedicalExpenseRules
import Canteen.ITA.S122_51.MedicalSupplement
import Canteen.ITA.S64.DisabilitySupports
import Canteen.ITA.S118_2.MedicalExpenseList
import Canteen.ITA.S74.TrustAttribution
import Canteen.ITA.S56.LoanAttribution
import Canteen.ITA.S125.SmallBusinessDeduction
import Canteen.ITA.S80.DebtForgiveness
import Canteen.ITA.S61.DebtForgivenessRelief
import Canteen.ITA.S80.ForgivenAmountTransfers
import Canteen.ITA.S80.DeemedSettlements
import Canteen.ITA.S88.BumpDenial
import Canteen.ITA.S112.DividendDeductionDenial
import Canteen.ITA.S34_1.OffCalendarFiscalPeriod
import Canteen.ITA.S18.InterestLimitation
import Canteen.ITA.S31.RestrictedFarmLoss
import Canteen.ITA.S34_2.StubPeriodAccrual
import Canteen.ITA.S87.AmalgamationShares
import Canteen.ITA.S10.Inventory
import Canteen.ITA.S89.LowRateIncomePool
import Canteen.ITA.S56.RestrictiveCovenants
import Canteen.ITA.S12.Inducements
import Canteen.ITA.S13.DepreciableLossTransfer
import Canteen.ITA.S18.PersonalServicesExpenses
import Canteen.ITA.S69.ShelteredDisposition
import Canteen.ITA.S129.DividendRefundRules
import Canteen.ITA.S191.PreferredShareTax
import Canteen.ITA.S187.PartIV1
import Canteen.ITA.S88.ControlTime
import Canteen.ITA.S89.GripAdditions
import Canteen.ITA.S110_6.QualifiedShares
import Canteen.ITA.S110_6.DeductionDenials
import Canteen.ITA.S110_6.Additional2024
import Canteen.ITA.S96.PartnershipAllocations
import Canteen.ITA.S84_1.IntergenerationalTransfer
import Canteen.ITA.S18.GroupRatio
import Canteen.ITA.S127.ScientificResearch
import Canteen.ITA.S28.CashMethod
import Canteen.ITA.S125_1.ManufacturingProcessing
import Canteen.ITA.S66.ResourcePools
import Canteen.ITA.S66.FlowThroughShares
import Canteen.ITA.S17.NonResidentDebt
import Canteen.ITA.S212_3.ForeignAffiliateDumping
import Canteen.ITA.S91.ForeignAccrualPropertyIncome
import Canteen.ITA.S126.ForeignTaxCredit
import Canteen.ITA.S247.TransferPricing
import Canteen.ITA.S69.InadequateConsideration
import Canteen.ITA.S245.GeneralAntiAvoidance
import Canteen.ITA.S219.BranchTax
import Canteen.ITA.S15.BackToBackLoans
import Canteen.ITA.S13.GovernmentAssistance
import Canteen.ITA.S93.AffiliateShareDisposition
import Canteen.ITA.S237_3.MandatoryDisclosure
import Canteen.ITA.S95.AffiliateIncomeCharacter
import Canteen.ITA.S85_1.ShareForShare
import Canteen.ITA.S143_3.ExpenditureLimits
import Canteen.ITA.S18.HybridMismatch
import Canteen.ITA.S79.SurrenderSeizure
import Canteen.ITA.S21.CapitalizedInterest
import Canteen.ITA.S87.AmalgamationDeemings
import Canteen.ITA.S88.WindingUpContinuity
import Canteen.ITA.S87.ForeignMerger
import Canteen.ITA.S87.AmalgamationPools
import Canteen.ITA.S127.ControlChange
import Canteen.ITA.S18.InventoryLossSuspension
import Canteen.ITA.S125.CcpcStatus
import Canteen.ITA.S13.GoodwillClass
import Canteen.ITA.S181.TaxableCapital
import Canteen.ITA.S125.AdjustedInvestmentIncome
import Canteen.ITA.S125_4.FilmCredits
import Canteen.ITA.S127_45.CleanTechnology
import Canteen.ITA.S127_48.CleanHydrogen
import Canteen.ITA.S127_44.CarbonCapture
import Canteen.ITA.S127_491.CleanElectricity
import Canteen.ITA.S127_49.CleanManufacturing
import Canteen.ITA.S127.CreditCarryover
import Canteen.ITA.S127.InvestmentCredits
import Canteen.ITA.S66.ForeignResource
import Canteen.ITA.S66.SuccessorPools
import Canteen.ITA.S13.ImmediateExpensing
import Canteen.ITA.S13.RentalPropertyCca
import Canteen.ITA.S13.LeasingPropertyCca
import Canteen.ITA.S125.BusinessCharacter
import Canteen.ITA.S90.UpstreamLoans
import Canteen.ITA.S78.UnpaidAmounts
import Canteen.ITA.S249.DeemedYearEnd
import Canteen.ITA.S219.CorporateEmigration
import Canteen.ITA.S13.AvailableForUse
import Canteen.ITA.S20.DebtTransfers
import Canteen.ITA.S13.LeasedPropertyAcquisitions
import Canteen.ITA.S157.CorporateInstalments
import Canteen.ITA.Reg5900.SurplusOrdering
import Canteen.ITA.S227.SourceDeductions
import Canteen.ITA.S261.FunctionalCurrency
import Canteen.ITA.S66.LimitedPartnerResource
import Canteen.ITA.S39.ForeignExchange
import Canteen.ITA.S95.BaseErosion
import Canteen.ITA.S135.PatronageDividends
import Canteen.ITA.S39.UpstreamLoanCurrency
import Canteen.ITA.S20.LeaseCancellation
import Canteen.ITA.S95.AffiliateReorganizations
import Canteen.ITA.S190.FinancialInstitutionsCapitalTax
import Canteen.ITA.Reg5900.SurplusAccounts
import Canteen.ITA.S37.ResearchExpenditures
import Canteen.ITA.S135.CooperativeShares
import Canteen.ITA.S137.CreditUnions
import Canteen.ITA.S13.ClassRules
import Canteen.ITA.S127.ResearchCreditRecapture
import Canteen.ITA.S95.AffiliateGainCurrency
import Canteen.ITA.S127.CarbonRebate
import Canteen.ITA.S127.RelatedSupplies
import Canteen.ITA.S142.FinancialInstitutionDebt
import Canteen.ITA.S142.DebtAccrual
import Canteen.ITA.S142.FinancialInstitutions
import Canteen.ITA.S147.EmployerPensionContributions
import Canteen.ITA.S127.AssistanceRepayments
import Canteen.ITA.S161.LateTax
import Canteen.ITA.S233.ForeignReporting
import Canteen.ITA.S250.CorporateResidence
import Canteen.ITA.S138.InsuranceReserves
import Canteen.ITA.S142.MarkToMarketChanges
import Canteen.ITA.S212.DeemedResidence
import Canteen.ITA.S138.DesignatedInsuranceProperty
import Canteen.ITA.S219.InsurerBranchTax
import Canteen.ITA.S131.MutualFundCorporations
import Canteen.ITA.S260.SecuritiesLending
import Canteen.ITA.S88.WindingUpLosses
import Canteen.ITA.S18.LandAndSoftCosts
import Canteen.ITA.S16_1.LeaseElection
import Canteen.ITA.S18_1.MatchableExpenditures
import Canteen.ITA.S143_2.TaxShelterInvestments
import Canteen.ITA.S80.DistressPreferredShares
import Canteen.ITA.S125_6.JournalismLabourCredit
import Canteen.ITA.S183_1.DividendSubstitutes
import Canteen.ITA.S125_2.ZeroEmissionManufacturing
import Canteen.ITA.S94_1.OffshoreInvestmentFunds
import Canteen.ITA.S80_3.LivestockDeferral
import Canteen.ITA.S125_7.WageSubsidy
import Canteen.ITA.S125_7.RentSubsidy
import Canteen.ITA.S125_7.RecoveryHiring
import Canteen.ITA.S122_1.SiftEntities
import Canteen.ITA.S20_3.WeakCurrencyDebt
import Canteen.ITA.S144_1.EmployeeHealthTrusts
import Canteen.ITA.S94_2.CommercialTrusts
import Canteen.ITA.S160.TransfereeLiability
import Canteen.ITA.S125_7.ExecutiveCompensation
import Canteen.ITA.S211.LifeInvestmentIncome
import Canteen.ITA.S139_1.Demutualization
import Canteen.ITA.Reg400.ProvincialAllocation
import Canteen.ITA.Reg2600.IndividualAllocation
import Canteen.ITA.S256_1.AttributeTrading
import Canteen.ITA.S214.DeemedPayments
import Canteen.ITA.S191.ExcludedDividends
import Canteen.ITA.S70.FarmFishingRollover
import Canteen.ITA.S212.BackToBack
import Canteen.ITA.S18.StapledSecurities
import Canteen.ITA.S127_46.LabourRequirements
import Canteen.ITA.S127_44.CcusRecovery
import Canteen.ITA.S18.ThinCapExtensions
import Canteen.ITA.S110_6.QsbcRules
import Canteen.ITA.S66.SuccessorRules
import Canteen.ITA.S93.PartnershipAffiliates
import Canteen.ITA.S95.AffiliateStatus
import Canteen.ITA.S95.FapiInstitutions
import Canteen.ITA.S13.CcaAcquisitions
import Canteen.ITA.S127.PartnershipCredits
import Canteen.ITA.S127.ResearchTransfers
import Canteen.ITA.S18.HybridExtensions
import Canteen.ITA.S18.EifelRules
import Canteen.ITA.S96.PartnershipRules
import Canteen.ITA.S37.ResearchRules
import Canteen.ITA.S129.RefundTiming
import Canteen.ITA.S89.AccountResets
import Canteen.ITA.S247.TransferPricingRules
import Canteen.ITA.S86_1.ForeignSpinOff
import Canteen.ITA.S12.AccrualRules
import Canteen.ITA.S20.LendingReserves
import Canteen.ITA.S20.DeductionRules
import Canteen.ITA.S66.FlowThroughRules
import Canteen.ITA.S66.ResourceAdjustments
import Canteen.ITA.S66.ResourcePoolRules
import Canteen.ITA.S127.CreditRules
import Canteen.ITA.S53.ForgivenBaseCarryover
import Canteen.ITA.S218_2.BranchInterestTax
import Canteen.ITA.S212_3.DumpingRules
import Canteen.ITA.S18.StraddleLosses
import Canteen.ITA.S18.PrepaidInterest
import Canteen.ITA.S85_1.ForeignShareExchange
import Canteen.ITA.S128_1.CorporateImmigration
import Canteen.ITA.S18.ThinCapAttribution
import Canteen.ITA.S111.LossRules
import Canteen.ITA.S183_3.RepurchaseTax
import Canteen.ITA.S123_6.BankSurtax
import Canteen.ITA.S127_48.HydrogenRules
import Canteen.ITA.S127_491.ElectricityRules
import Canteen.ITA.S127_45.TechnologyRules
import Canteen.ITA.S127_44.CcusRules
import Canteen.ITA.S127_49.ManufacturingRules
import Canteen.ITA.S91.FapiTiming
import Canteen.ITA.S90.AffiliateDistributions
import Canteen.ITA.S126.ForeignTaxRestrictions
import Canteen.ITA.S10_1.DerivativesMarkToMarket
import Canteen.ITA.S212.WithholdingRest
import Canteen.ITA.S135.PatronageRules
import Canteen.ITA.S130_1.MortgageInvestment
import Canteen.ITA.S66.ExplorationRules
import Canteen.ITA.S142_7.ForeignBankBranch
import Canteen.ITA.S211_6.EnvironmentalTrust
import Canteen.ITA.S27_1.EmissionsAllowances
import Canteen.ITA.S138.InsuranceTransfers
import Canteen.ITA.S138.MultinationalInsurers
import Canteen.ITA.S138.TransitionContinuity
import Canteen.ITA.S131.FundSwitches
import Canteen.ITA.S93_4.ForeignAccrualBusinessIncome
import Canteen.ITA.S93_2.ForeignEntityShares
import Canteen.ITA.S209.CarvedOutIncome
import Canteen.ITA.S249.TaxationYear
import Canteen.ITA.S79.SurrenderDefinitions
import Canteen.ITA.S115_2.InvestmentServices
import Canteen.ITA.S19.Advertising
import Canteen.ITA.S80_1.ExpropriationAssets
import Canteen.ITA.S76.PaymentInKind
import Canteen.ITA.S67_7.DeniedOutlays
import Canteen.ITA.S9.BusinessIncome
import Canteen.ITA.S237_4.DisclosureFiling
import Canteen.ITA.S237_1.TaxShelters
import Canteen.ITA.S97.PartnershipTransfers
import Canteen.ITA.S116.ClearanceCertificates
import Canteen.ITA.S215.PartXIIIRemittance
import Canteen.ITA.S132_2.MutualFundMergers
import Canteen.ITA.S132_11.FundYearEnd
import Canteen.ITA.S137_1.DepositInsurers
import Canteen.ITA.S210_2.DesignatedBeneficiaries
import Canteen.ITA.S227.WithholdingTrust
import Canteen.ITA.S153.SourceWithholding
import Canteen.ITA.S161.InstalmentInterest
import Canteen.ITA.S163.FalseStatements
import Canteen.ITA.S162.InformationReturnPenalties
import Canteen.ITA.S49.Options
import Canteen.ITA.S233_8.CountryByCountry
import Canteen.ITA.S144.ProfitSharing
import Canteen.ITA.S233_1.RelatedNonResidents
import Canteen.ITA.S20_01.PlanDeductions
import Canteen.ITA.S138_1.SegregatedFunds
import Canteen.ITA.S20_2.ForeignBankInterest
import Canteen.ITA.S181_3.FinancialInstitutionCapital
import Canteen.ITA.S143.Congregations
import Canteen.ITA.S261.CurrencyTransitions
import Canteen.ITA.S152.Reassessment
import Canteen.ITA.S165.Objections
import Canteen.ITA.S16.BlendedPayments
import Canteen.ITA.S59.ResourceDisposals
import Canteen.ITA.S132.MutualFundTrusts
import Canteen.ITA.S220.TaxpayerRelief
import Canteen.ITA.S148.LifeInsurancePolicies
import Canteen.ITA.S12_2.PolicyAccrual
import Canteen.ITA.S164.Refunds
import Canteen.ITA.S230.BooksAndRecords
import Canteen.ITA.S222.Collections
import Canteen.ITA.S163_2.ThirdPartyPenalties
import Canteen.ITA.S152.Determinations
import Canteen.ITA.S7.OptionRules
import Canteen.ITA.S250.InternationalShipping
import Canteen.ITA.S156.IndividualInstalments
import Canteen.ITA.S125_4.FilmCreditRules
import Canteen.ITA.S222.CollectionMeasures
import Canteen.ITA.S138_1.SegregatedFundMergers
import Canteen.ITA.S128_2.CorporateMigration
import Canteen.ITA.S110_6.ExemptionLimits
import Canteen.ITA.S248.SalesTaxCredits
import Canteen.ITA.S248.GeneralRules
import Canteen.ITA.S248.SubstitutionAndSeries
import Canteen.ITA.S239.Offences
import Canteen.ITA.S244.Procedure
import Canteen.ITA.S127.FarmFuelCharge
import Canteen.ITA.S127.AirQualityCredit
import Canteen.ITA.S185.ShareholderLiability
import Canteen.ITA.S149.ExemptEntities
import Canteen.ITA.S149.ExemptStatus
import Canteen.ITA.S169.Appeals
import Canteen.ITA.S150.ReturnFiling
import Canteen.ITA.S160_4.RefundsAndTransfers
import Canteen.ITA.S150_1.ElectronicFiling
import Canteen.ITA.S248.InterpretationRules
import Canteen.ITA.S251_2.TrustLossRestriction
import Canteen.ITA.S256.ControlExceptions
import Canteen.ITA.S88.AffiliateLiquidation
import Canteen.ITA.S88.WindingUpRules
import Canteen.ITA.S87.ForeignMergerRules
import Canteen.ITA.S112.FinancialInstitutionShares
import Canteen.ITA.S84_1.SurplusStrippingRules
import Canteen.ITA.S186.PartIVRules
import Canteen.ITA.S111.ForeignCurrencyDebtLoss
import Canteen.ITA.S125.PassiveGrindAssociation
import Canteen.ITA.S15.LoanBenefitRules
import Canteen.ITA.S39.CapitalLossRules
import Canteen.ITA.S40.NegativeCostRules
import Canteen.ITA.S52.CostRules
import Canteen.ITA.S127.CreditOrdering
import Canteen.ITA.S258.ForeignPreferredDividends
import Canteen.ITA.S20.ReserveRecoveryRules
import Canteen.ITA.S88.WindUpInterestCapacity
import Canteen.ITA.S13.VesselClasses
import Canteen.ITA.S253_1.LimitedPartnerRules
import Canteen.ITA.S70.FarmTrustRollovers
import Canteen.ITA.S107.TrustInterestLosses
import Canteen.ITA.S107.DistributionExceptions
import Canteen.ITA.S107.SiftWindUps
import Canteen.ITA.S94.NonResidentTrusts
import Canteen.ITA.S94.DeemedContributions
import Canteen.ITA.S94.ElectingContributors
import Canteen.ITA.S110_6.FlowThroughGains2025
import Canteen.ITA.S212.BackToBackLinks
import Canteen.ITA.S218.ParentLendingSubsidiary
import Canteen.ITA.S212.StrippingConduits
import Canteen.ITA.S80.ForgivenessRemnants
import Canteen.ITA.S142.InsurerTransition
import Canteen.ITA.S85.RolloverElections
import Canteen.ITA.S94.NonResidentTrustLimits
import Canteen.ITA.S15.ForeignDivisions
import Canteen.ITA.S85.CostContinuity
import Canteen.ITA.S80.SyntheticDispositions
import Canteen.ITA.S218_3.PropertyFundInvestors
import Canteen.ITA.S48_1.GoingPublicElection
import Canteen.ITA.S73.FamilyFarmRules
import Canteen.ITA.S67_7.RentalRelief2024
import Canteen.ITA.S127.RefundAssociation
import Canteen.ITA.S88.WindUpPartnerships
import Canteen.ITA.S212.RoyaltyWithholding
import Canteen.ITA.S20.WarrantyReserves
import Canteen.ITA.S125.BusinessLimitAllocation
import Canteen.ITA.S89.GripRemnants
import Canteen.ITA.S18.PrepaidResearch
import Canteen.ITA.S7.OptionDispositions
import Canteen.ITA.S82.DividendAdjustments
import Canteen.ITA.S216.CorporateRentalElection
import Canteen.ITA.S68.ConsiderationAllocation
import Canteen.ITA.S34_2.StubShortfall
import Canteen.ITA.S67.JointVehiclesAndFines
import Canteen.ITA.S101.PartnershipFarmland
import Canteen.ITA.S256.ControlAcquisition
import Canteen.ITA.S96.AtRiskReductions
import Canteen.ITA.S212.OtherBusinessWithholding
import Canteen.ITA.S97.PartnershipTransferBenefit
import Canteen.ITA.S214.InterestDividendDesignation
import Canteen.ITA.S12.BadDebtRecovery
import Canteen.ITA.S13.ReacceleratedIncentive
import Canteen.ITA.S13.VehicleDisposition
import Canteen.ITA.S13.CostStepAndTerminalLoss
import Canteen.ITA.S191.LiabilityTransfer
import Canteen.ITA.S66.ResourceControlTiming
import Canteen.ITA.S66.ForeignExplorationDeduction
import Canteen.ITA.S190.InsurerAndForeignBankCapital
import Canteen.ITA.S95.ParticipatingPercentage
import Canteen.ITA.Reg5900.AffiliateBusinessLocation
import Canteen.ITA.Reg5900.SurplusEntitlement
import Canteen.ITA.S95.QualifyingParticipants
import Canteen.ITA.S95.IntraGroupCurrency
import Canteen.ITA.S95.AffiliateRegulatedBusiness
import Canteen.ITA.Reg5900.ElectedDividend
import Canteen.ITA.Reg5900.SurplusReorganizations
import Canteen.ITA.Reg5900.SurplusMergers
import Canteen.ITA.Reg5900.AffiliatesThroughPartnerships
import Canteen.ITA.S127.PrescribedInvestmentProperty
import Canteen.ITA.S12.DerivativeForwards
import Canteen.ITA.S20.IncomeAndDeductionItems
import Canteen.ITA.S110_6.EmployeeOwnershipExemption
import Canteen.ITA.S157.InstalmentBases
import Canteen.ITA.Reg400.PermanentEstablishment
import Canteen.ITA.S248.PreferredShareDefinitions
import Canteen.ITA.S248.DispositionAndCostAmount
import Canteen.ITA.S112.DividendRentalArrangements
import Canteen.ITA.S66.ResourceExpenseKinds
import Canteen.ITA.S127.MiningExplorationCredits
import Canteen.ITA.S18.HybridDefinitions
import Canteen.ITA.S18.AdjustedTaxableIncome
import Canteen.ITA.S129.ForeignInvestmentIncome
import Canteen.ITA.S18.ExcludedInterest
import Canteen.ITA.S95.SpecifiedPersons
import Canteen.ITA.S66.AcceleratedExpenses
import Canteen.ITA.S125_1.ManufacturingAdjustments
import Canteen.ITA.S13.PropertyInClasses
import Canteen.ITA.S13.ClassElections
import Canteen.ITA.S127.QualifiedProperty
import Canteen.ITA.S66.FlowThroughShareDefinition
import Canteen.ITA.S125_4.CanadianProduction
import Canteen.ITA.S13.ExemptLeasingProperty
import Canteen.ITA.S110_6.PrescribedShares
import Canteen.ITA.S17.PertinentLoans
import Canteen.ITA.S22.CeasingBusiness
import Canteen.ITA.S32.AgentsAndProspectors
import Canteen.ITA.S12.PrescribedDebtAccrual
import Canteen.ITA.S130.SpecialCorporations
import Canteen.ITA.S89.CorporationClasses
import Canteen.ITA.S20.MiningTaxes
import Canteen.ITA.S138.InsurerCarryingCost
import Canteen.ITA.S18.AutomobileAllowances
import Canteen.ITA.S20.SurveyReserve
import Canteen.ITA.S95.InsuranceSwaps
import Canteen.ITA.S126.ForeignOilGas
import Canteen.ITA.S142.ResidualAmortization
import Canteen.ITA.S142.PrescribedMarkToMarket
import Canteen.ITA.S142.DebtAccrualAdjustments
import Canteen.ITA.S20.DesignatedCountryReserve
import Canteen.ITA.S10.PrescribedInventory
import Canteen.ITA.S95.AffiliateComputation
import Canteen.ITA.S13.HalfYearTransfers
import Canteen.ITA.S13.SpecifiedEnergyProperty
import Canteen.ITA.S13.LeasingPropertyRules
import Canteen.ITA.S13.LeaseholdsAndLimitedLife
import Canteen.ITA.S12.ResidualBusinessRules
import Canteen.ITA.S13.UnitsOfProduction
import Canteen.ITA.S104.EligibleGains
import Canteen.ITA.S110_1.CorporateGiftRules
import Canteen.ITA.S128.CorporateBankruptcy
import Canteen.ITA.S88.AmalgamationControl
import Canteen.ITA.S159.LegalRepresentatives
import Canteen.ITA.S186.PartIVExemptions
import Canteen.ITA.S66.RenewableConservation
import Canteen.ITA.S54.ResidualCorporateRules
import Canteen.ITA.S80.SettlementRules
import Canteen.ITA.S87.ContinuityDeemings
import Canteen.ITA.S53.ShareCostBase
import Canteen.ITA.S125.SpecifiedCorporateIncome
import Canteen.ITA.S129.RefundablePortion
import Canteen.ITA.S18.EifelLossesAndLeases
import Canteen.ITA.S95.NonQualifyingBusiness
import Canteen.ITA.S52.StockDividendCost
import Canteen.ITA.S87.ContinuationPurposes
import Canteen.ITA.S18.EmployerArrangements
import Canteen.ITA.S40.ObligationExchange
import Canteen.ITA.Reg5900.AccrualLossCarryover
import Canteen.ITA.S13.CommonClasses
import Canteen.ITA.S13.AdditionalAllowances
import Canteen.ITA.S127.ResearchExclusions
import Canteen.ITA.S13.CleanEnergyClasses
import Canteen.ITA.S13.InfrastructureClasses
import Canteen.ITA.ITAR26.ValuationDay
import Canteen.ITA.ITCIA.TreatyInterpretation
import Canteen.ITA.S125_5.AccreditedProduction
import Canteen.ITA.S227.PrescribedSecurityInterest
import Canteen.ITA.S142.ConvertibleObligations
import Canteen.ITA.S7.PrescribedEmployeeShare
import Canteen.ITA.Reg400.ServiceSalaries
import Canteen.ITA.Reg5900.AffiliateEarnings
import Canteen.ITA.S13.ReacceleratedStraddle
import Canteen.ITA.S88.AffiliateElectionDeadlines
import Canteen.ITA.S13.CleanEnergyCompliance
import Canteen.ITA.Reg5900.LiquidationSurplus
import Canteen.ITA.Reg5900.GroupTaxation
import Canteen.ITA.Reg5900.AffiliateEarningsRules
import Canteen.ITA.Reg5900.TaxableDesignation
import Canteen.ITA.S248.SalaryDeferral
import Canteen.ITA.S253.DeemedBusiness
import Canteen.ITA.S67.ReasonableOutlays
import Canteen.ITA.S236.CorporateReturns
import Canteen.ITA.S139.Mutualization
import Canteen.ITA.Reg5900.ConsolidatedFat
import Canteen.ITA.Reg5900.RecharacterizedPayments
import Canteen.ITA.Reg5900.BookDepreciation
import Canteen.ITA.Reg5900.SurplusStubPeriods
import Canteen.ITA.Reg5900.SurplusGenerators
import Canteen.ITA.Reg5900.TransparentAffiliates
import Canteen.ITA.Reg5900.ImmigratingAffiliate
import Canteen.ITA.Reg5900.GroupTransparency
import Canteen.ITA.Reg5900.SurplusGeneralRules
import Canteen.ITA.Reg5900.DesignatedPersonExceptions
import Canteen.ITA.Reg5900.FreshStartEarnings
import Canteen.ITA.S149.PensionCorporations
import Canteen.ITA.S127.LoggingIncome
import Canteen.ITA.S181.PrescribedProportion
import Canteen.ITA.S27.CrownCorporations
import Canteen.ITA.S20.AccessibilityOutlays
import Canteen.ITA.S12.PrescribedInducements
import Canteen.ITA.S13.ExpensingGroups
import Canteen.ITA.S146_2.TaxFreeSavings
import Canteen.ITA.S146_1.EducationSavings
import Canteen.ITA.S146_4.DisabilitySavings
import Canteen.ITA.S146_3.RRIFPayments
import Canteen.ITA.S204_1.RRSPExcess
import Canteen.ITA.S122_61.ChildBenefit
import Canteen.ITA.S104.TrustDesignations
import Canteen.ITA.S146.RRSPDeath
import Canteen.ITA.S146_02.LifelongLearning
import Canteen.ITA.S105.TrustBenefits
import Canteen.ITA.S110_7.NorthernResidents
import Canteen.ITA.S122_91.TrainingCredit
import Canteen.ITA.S74.AttributionLimits
import Canteen.ITA.S118_02.DigitalNews
import Canteen.ITA.S122_9.SchoolSupplies
import Canteen.ITA.S122_92.Multigenerational
import Canteen.ITA.S118_041.HomeAccessibility
import Canteen.ITA.S122_5.GstSpecial
import Canteen.ITA.S207_04.PlanInvestments
import Canteen.ITA.S70.DeathIncome
import Canteen.ITA.S127_54.SpecialForeignCredit
import Canteen.ITA.S104.TrustForeignIncome
import Canteen.ITA.S60_02.RDSPRollover
import Canteen.ITA.S147_3.PensionTransfers
import Canteen.ITA.S147.DeferredProfitSharing
import Canteen.ITA.S147_5.PooledPension
import Canteen.ITA.S122_3.OverseasEmployment
import Canteen.ITA.S110_2.LumpSumAveraging
import Canteen.ITA.S118.CreditEligibility
import Canteen.ITA.S104.EstateBenefits
import Canteen.ITA.S107.TrustInterests
import Canteen.ITA.S108.UnitTrust
import Canteen.ITA.S118.TopUpCredit
import Canteen.ITA.S56.Scholarships
import Canteen.ITA.S6.HousingLoss
import Canteen.ITA.S6.WageLoss
import Canteen.ITA.S6.BenefitsInKind
import Canteen.ITA.S8.EmploymentExpenses
import Canteen.ITA.S8.CommissionExpenses
import Canteen.ITA.S8.Tradespeople
import Canteen.ITA.S8.SpecialDeductions
import Canteen.ITA.S6.WorkSiteBenefits
import Canteen.ITA.S5.EmploymentIncome
import Canteen.ITA.S147_2.EmployeePensionContributions
import Canteen.ITA.S114.PartYearResidents
import Canteen.ITA.S56.PensionIncome
import Canteen.ITA.S110.SocialAssistance
import Canteen.ITA.S81.VolunteerAndTravel
import Canteen.ITA.S118_8.SpousalTransfer
import Canteen.ITA.S118_95.CreditOrder
import Canteen.ITA.S104.DeemedResidentTrusts
import Canteen.ITA.S108.TestamentaryTrust
import Canteen.ITA.S8.ApprenticeMechanics
import Canteen.ITA.S8.TransportAndDues
import Canteen.ITA.S6.EmployeeBenefitPlans
import Canteen.ITA.S8.GstAndForfeitures
import Canteen.ITA.S60.LegalExpenses
import Canteen.ITA.S56.ResearchGrants
import Canteen.ITA.S56.RetirementCompensation
import Canteen.ITA.S207_5.RcaRefundableTax
import Canteen.ITA.S207_8.ExcessEpsp
import Canteen.ITA.S60.PensionRepayments
import Canteen.ITA.S60.OtherIncomeItems
import Canteen.ITA.S147.DpspRegistration
import Canteen.ITA.S147_5.PrppRegistration
import Canteen.ITA.S147_5.PrppExemptIncome
import Canteen.ITA.S147_5.PrppInvestments
import Canteen.ITA.S147_3.PlanToPlanTransfers
import Canteen.ITA.S122_5.GstOneTime
import Canteen.ITA.S207_5.RcaAdvantage
import Canteen.ITA.S122_8.ClimateActionIncentive
import Canteen.ITA.S122_93.PersonalSupportWorker
import Canteen.ITA.S160_2.PlanJointLiability
import Canteen.ITA.S146_5.AdvancedLifeAnnuity
import Canteen.ITA.S205.AldaExcessTax
import Canteen.ITA.S217.NonResidentBenefits
import Canteen.ITA.S143_1.AmateurAthleteTrust
import Canteen.ITA.S145.SubPlans
import Canteen.ITA.S159.DeathInstalments
import Canteen.ITA.S54_1.JobRelocation
import Canteen.ITA.S127_4.LabourSponsoredCredit
import Canteen.ITA.S127_52.MinimumTaxAdjustments
import Canteen.ITA.S212.PartXIIIExceptions
import Canteen.ITA.S146.RrspRegistration
import Canteen.ITA.S146.RrspOtherRules
import Canteen.ITA.S146_3.RrifRules
import Canteen.ITA.S146_6.FhsaAdministration
import Canteen.ITA.S146_2.TfsaCessation
import Canteen.ITA.S147_4.RppAnnuityContracts
import Canteen.ITA.S147.DpspRemnants
import Canteen.ITA.S147_1.RppRegistration
import Canteen.ITA.S148_1.FuneralArrangements
import Canteen.ITA.S118_1.GiftReceipts
import Canteen.ITA.S118_5.TuitionFees
import Canteen.ITA.S108.TrustInterpretation
import Canteen.ITA.S122_5.GstCreditAdministration
import Canteen.ITA.S122_7.CwbAdvances
import Canteen.ITA.S3.CorporateYear
import Canteen.Transactions.DebtSwap
import Canteen.ITA.S87.Amalgamation
import Canteen.ITA.S39.CanadianSecurities
import Canteen.ITA.S50.BadDebtOrShare
import Canteen.ITA.S74.CorporateAttribution
import Canteen.Transactions.SisterCompanyRepurchase
import Canteen.Transactions.Crystallization
import Canteen.Transactions.SaleThroughHoldco
import Canteen.Transactions.EstateFreeze
import Canteen.Transactions.FamilyTrustFreeze

/-!
# Every graph page, and what is on it

`scripts/blueprint.sh` renders each page to `docs/graphs/<file>.md`. Every diagram is drawn
from the Lean definitions, so it always shows the rule as encoded. The architecture page is
drawn from the compiled modules by the script itself.
-/

namespace Canteen.Graphs

open Canteen.ITA

/-- A page of diagrams: file name, title, introduction, and (heading, Mermaid source) pairs. -/
structure Page where
  file : String
  title : String
  intro : String
  diagrams : List (String × String)

/-- Rule X with both condition B and the exception left to judgment. -/
def ruleXCalls : List JudgmentCall :=
  [{ id := "J-B", question := "Is condition B met?", riskIfYes := .medium, riskIfNo := .low },
   { id := "J-E", question := "Does the exception apply?", riskIfYes := .high, riskIfNo := .low }]

def ruleXFacts (b : List Judgment) : Examples.XFacts :=
  ⟨true, answerOf b "J-B", answerOf b "J-E"⟩

/-- A sale with purchases on days −31, −30, +30 and +31, to show the edges of the period. -/
def boundaries : SuperficialLoss.Facts :=
  let buy (d : Date) : SuperficialLoss.Acquisition :=
    { description := "100 common shares of ABC Ltd.", date := d, acquirer := .taxpayer,
      identity := .same, heldAtEndOfPeriod := true }
  ⟨{ description := "100 common shares of ABC Ltd.", date := ⟨2025, 6, 15⟩,
     proceeds := 100000, adjustedCostBase := 150000, outlaysAndExpenses := 0 },
   [buy ⟨2025, 5, 15⟩, buy ⟨2025, 5, 16⟩, buy ⟨2025, 7, 15⟩, buy ⟨2025, 7, 16⟩]⟩

/-- A debt taken as the price of capital property, sold at a loss, with the income purpose and
arm's length dealing both left to judgment. -/
def debtCalls : List JudgmentCall :=
  [{ id := "J-PURPOSE", question := "Was the debt acquired to gain or produce income from a business or property?",
     riskIfYes := .medium, riskIfNo := .medium },
   { id := "J-ARM", question := "Was the taxpayer dealing at arm's length with the buyer?",
     riskIfYes := .medium, riskIfNo := .low }]

def debtFacts (b : List Judgment) : Paragraph40_2_g.Facts :=
  { sl := ⟨{ description := "a promissory note", date := ⟨2025, 5, 1⟩, proceeds := 600000,
             adjustedCostBase := 1000000, outlaysAndExpenses := 0 }, []⟩,
    debt := { isDebtOrRight := true, incomePurpose := Answer.ofBranch "J-PURPOSE" b,
              considerationForCapitalProperty := true, armsLength := Answer.ofBranch "J-ARM" b } }

/-- A family group: spouses, their companies, a partnership and a trust, and a friend. -/
def familyGroup : AffiliatedPersons.World :=
  { persons := [⟨0, "Ann", .individual⟩, ⟨1, "Bob (Ann's spouse)", .individual⟩, ⟨2, "Cy (a friend)", .individual⟩,
                ⟨10, "Annco", .corporation⟩, ⟨11, "Famco", .corporation⟩, ⟨12, "Cyco", .corporation⟩,
                ⟨20, "AB Partners", .partnership⟩, ⟨30, "The Family Trust", .trust⟩],
    spouses := [(0, 1)],
    controls := [⟨10, .person 0, .fact true, false⟩, ⟨11, .group [0, 1], .fact true, false⟩, ⟨12, .person 2, .fact true, false⟩],
    partnershipInterests := [⟨20, 0, 30, 30⟩, ⟨20, 1, 30, 30⟩, ⟨20, 2, 40, 40⟩],
    beneficialInterests := [⟨30, 1, 60, 60⟩, ⟨30, 2, 40, 40⟩] }

/-- Three generations, with an in-law, a cousin, a child adopted in fact, and two companies. -/
def threeGenerations : AffiliatedPersons.World :=
  { persons := [⟨0, "Gran", .individual⟩, ⟨1, "Ann", .individual⟩, ⟨2, "Uncle", .individual⟩, ⟨3, "Bob", .individual⟩,
                ⟨4, "Kid", .individual⟩, ⟨5, "Cousin", .individual⟩, ⟨6, "Ward", .individual⟩,
                ⟨10, "Annco", .corporation⟩, ⟨11, "Cousinco", .corporation⟩],
    spouses := [(1, 3)], children := [(0, 1), (0, 2), (1, 4), (2, 5)], adoptions := [(1, 6)],
    controls := [⟨10, .person 1, .fact true, false⟩, ⟨11, .person 5, .fact true, false⟩] }

/-- A parent (Pco, controlled by Ann) and its subsidiary (Sco) amalgamate to form Newco,
controlled by Ann. -/
def parentSubAmalgamation : Amalgamation.Facts :=
  { before := { persons := [⟨0, "Ann", .individual⟩, ⟨10, "Pco", .corporation⟩, ⟨11, "Sco", .corporation⟩],
                controls := [⟨10, .person 0, .fact true, false⟩, ⟨11, .person 10, .fact true, false⟩] },
    predecessors := [10, 11], newCorp := ⟨20, "Newco (supposed)", .corporation⟩,
    controlAfter := [⟨20, .person 0, .fact true, false⟩] }

def holding (h : Examples.Holding) : String :=
  s!"{h.units} units, election {if h.electionFiled then "filed" else "not filed"}"

/-- The provisions on the provision map, by the module that encodes them. -/
def provisions : List (Lean.Name × String) :=
  [(`Canteen.ITA.S54.SuperficialLoss, "54 \"superficial loss\""),
   (`Canteen.ITA.S54.SuperficialLossStatute, "54 \"superficial loss\", in statute form"),
   (`Canteen.ITA.S40.LossDenial, "40(2)(g)(i) superficial losses"),
   (`Canteen.ITA.S40.Paragraph40_2_g_Facts, "40(2)(g): the facts"),
   (`Canteen.ITA.S40.DebtLoss, "40(2)(g)(ii) debts"),
   (`Canteen.ITA.S40.PersonalUseLoss, "40(2)(g)(iii) personal-use property, with 54 definitions"),
   (`Canteen.ITA.S40.PlanTransferLoss, "40(2)(g)(iv) registered plans"),
   (`Canteen.ITA.S40.Paragraph40_2_g, "40(2)(g) as a whole"),
   (`Canteen.ITA.S40.SuspendedLoss, "40(3.3) to (3.5) suspended losses"),
   (`Canteen.ITA.S40.ShareToAffiliate, "40(3.6), 53(1)(f.2) shares to an affiliated corporation"),
   (`Canteen.ITA.S40.RelatedDebt, "40(2)(e.1), 53(1)(f.1) debts within a related group"),
   (`Canteen.ITA.S40.PrincipalResidence, "40(2)(b), 54 principal residence"),
   (`Canteen.ITA.S50.BadDebtPersonalUse, "50(2) bad personal-use debts"),
   (`Canteen.ITA.S53.CostAddition, "53(1)(f) cost of substituted property"),
   (`Canteen.ITA.S251_1.Affiliation, "251.1(1)(a), two persons"),
   (`Canteen.ITA.S251_1.AffiliatedPersons, "251.1 affiliated persons, with 248(1) and 251(6)"),
   (`Canteen.ITA.S251.RelatedPersons, "251(1) to (6) related persons, arm's length"),
   (`Canteen.ITA.S251.Amalgamation, "251.1(2), 251(3.1), (3.2) amalgamations"),
   (`Canteen.ITA.S38.CapitalGains, "38 to 41 capital gains and losses"),
   (`Canteen.ITA.S3.Income, "3 income for the year"),
   (`Canteen.ITA.S111.NetCapitalLoss, "111 net capital losses, taxable income"),
   (`Canteen.ITA.S69.NonArmsLength, "69(1) not at arm's length, and gifts"),
   (`Canteen.ITA.S73.SpousalRollover, "73(1)-(1.02) the spousal rollover"),
   (`Canteen.ITA.S70.Death, "70(5), (6) death"),
   (`Canteen.ITA.S74.Attribution, "74.2(1), 74.5 attribution of capital gains"),
   (`Canteen.ITA.S45.ChangeInUse, "45(1) to (4) change in use"),
   (`Canteen.ITA.S85.TransferToCorporation, "85(1), (2.1) transfer to a corporation"),
   (`Canteen.ITA.S84_1.SurplusStripping, "84.1 shares to a non-arm's length corporation"),
   (`Canteen.ITA.S110_6.CapitalGainsDeduction, "110.6 the capital gains deduction"),
   (`Canteen.ITA.S251_2.LossRestrictionEvent, "251.2(2)(a), 256(7)(a) loss restriction events"),
   (`Canteen.ITA.S74.IncomeAttribution, "74.1, 74.5(2), (3)(a) attribution of income"),
   (`Canteen.ITA.S82.Dividends, "82(1), 121 dividends, gross-up and credit"),
   (`Canteen.ITA.S55.IntercorporateDividends, "112(1), 55(2) intercorporate dividends"),
   (`Canteen.ITA.S13.Depreciable, "13(1), (21), 20(16) recapture and terminal loss"),
   (`Canteen.ITA.S84.Redemption, "84(3) redemptions"),
   (`Canteen.ITA.S89.CapitalDividendAccount, "83(2), 89(1) capital dividends"),
   (`Canteen.ITA.S86.ShareExchange, "86 share exchanges, estate freezes"),
   (`Canteen.ITA.S44.ReplacementProperty, "44(1) replacement property"),
   (`Canteen.ITA.S47.IdenticalProperties, "47 identical properties"),
   (`Canteen.ITA.S186.Connected, "186(2), (4) connected corporations"),
   (`Canteen.ITA.S84.ReturnOfCapital, "84(4), (4.1), 40(3) returns of capital"),
   (`Canteen.ITA.S88.WindingUp, "88(1) winding-up and the bump"),
   (`Canteen.ITA.S87.Amalgamation, "87(1), (2)(e), (4) amalgamations"),
   (`Canteen.ITA.S51.ConvertibleProperty, "51 convertible property"),
   (`Canteen.ITA.S3.IndividualYear, "2(2), 3 an individual's year, to taxable income"),
   (`Canteen.ITA.S39.CanadianSecurities, "39(4) to (6) the Canadian securities election"),
   (`Canteen.ITA.S50.BadDebtOrShare, "50(1) bad debts and worthless shares"),
   (`Canteen.ITA.S43.PartialDisposition, "43(1) part of a property"),
   (`Canteen.ITA.S74.CorporateAttribution, "74.4 corporate attribution"),
   (`Canteen.ITA.S120_4.SplitIncome, "120.4 tax on split income"),
   (`Canteen.ITA.S117.Rates, "117(2) the federal rates"),
   (`Canteen.ITA.S118.PersonalCredits, "118(1), (1.1) personal amounts"),
   (`Canteen.ITA.S118_1.Donations, "118.1 the donation credit"),
   (`Canteen.ITA.S123.CorporateRates, "123 to 125 corporate rates"),
   (`Canteen.ITA.S129.RefundableTax, "123.3, 129, 186 refundable taxes"),
   (`Canteen.ITA.S15.ShareholderLoans, "15(2), 80.4 shareholder loans"),
   (`Canteen.ITA.S89.GeneralRateIncomePool, "89(1), 185.1 the general rate income pool"),
   (`Canteen.ITA.S127_5.MinimumTax, "127.5 to 127.531, 120.2 the minimum tax"),
   (`Canteen.ITA.S20.InterestDeductibility, "20(1)(c), 20(3) interest on borrowed money"),
   (`Canteen.ITA.S118_2.MedicalExpenses, "118.2(1) the medical expense credit"),
   (`Canteen.ITA.S118_3.Disability, "118.3(1), (2) the disability credit"),
   (`Canteen.ITA.S60_03.PensionSplitting, "118(2), (3), 60.03 pension income and splitting"),
   (`Canteen.ITA.S180_2.OasRecovery, "180.2, 60(w) the OAS recovery tax"),
   (`Canteen.ITA.S84.PaidUpCapitalIncrease, "84(1), 53(1)(b) an increase in paid-up capital"),
   (`Canteen.ITA.S118_7.EmploymentCredits, "118(10), 118.7, 60(e.1) employment, CPP and EI"),
   (`Canteen.ITA.S117_1.YearAmounts, "117.1 indexation, and each year's amounts"),
   (`Canteen.ITA.S118_01.SmallCredits, "118.01 to 118.07 adoption, accessibility, home buyers', volunteers"),
   (`Canteen.ITA.S118_5.Tuition, "118.5, 118.61, 118.81, 118.9 tuition"),
   (`Canteen.ITA.S56.Support, "56(1)(b), 56.1(4), 60(b) support"),
   (`Canteen.ITA.S63.ChildCare, "63 child care expenses"),
   (`Canteen.ITA.S62.MovingExpenses, "62(1)-(3), 248(1) moving expenses"),
   (`Canteen.ITA.S6.StandbyCharge, "6(1)(e), (k), 6(2), (2.1) the standby charge and operating benefit"),
   (`Canteen.ITA.S112.StopLoss, "112(3) to (4.22), (5.5), (5.6), (6.1) the stop-loss on shares"),
   (`Canteen.ITA.S84.WindingUpDividend, "84(2) a distribution on winding-up"),
   (`Canteen.ITA.S15.ShareholderBenefit, "15(1) shareholder benefits"),
   (`Canteen.ITA.S44_1.SmallBusinessRollover, "44.1 the small business investment rollover"),
   (`Canteen.ITA.S46.PersonalUse, "46 personal-use property, the $1,000 rule"),
   (`Canteen.ITA.S7.StockOptions, "7, 110(1)(d), (d.1) employee stock options"),
   (`Canteen.ITA.S110_1.CorporateDonations, "110.1(1)(a), (c), (d) a corporation's charitable, cultural and ecological gifts"),
   (`Canteen.ITA.S111.NonCapitalLoss, "111(1)(a), (3), (8) non-capital losses"),
   (`Canteen.ITA.S125.BusinessLimit, "125(2), (3), (5)(b), (5.1) the business limit, shared and ground"),
   (`Canteen.ITA.S256.Associated, "256(1), (2) associated corporations"),
   (`Canteen.ITA.S67_1.MealsEntertainment, "67.1 meals and entertainment"),
   (`Canteen.ITA.S20.FinancingExpenses, "20(1)(e), (e.1), (f) financing expenses and discounts"),
   (`Canteen.ITA.S18.WorkSpace, "18(12), 8(13) work space in the home"),
   (`Canteen.ITA.S20.DoubtfulDebts, "12(1)(d), (i), 20(1)(l), (p) doubtful and bad debts"),
   (`Canteen.ITA.S20.AdvancePayments, "12(1)(a), (e), 20(1)(m) amounts received in advance"),
   (`Canteen.ITA.S20.InstalmentSales, "20(1)(n), 20(8) the reserve for unpaid amounts on property sold"),
   (`Canteen.ITA.S18.PrepaidExpenses, "18(9) prepaid expenses"),
   (`Canteen.ITA.S18.ThinCapitalization, "18(4), 214(16) thin capitalization and the deemed dividend"),
   (`Canteen.ITA.S212.Withholding, "212(1)(a), (b), (2) Part XIII on management fees, interest and dividends"),
   (`Canteen.ITA.S216.RentalElection, "212(1)(d), 216(1), 120(1) a non-resident's rent and the election"),
   (`Canteen.ITA.S116.Purchaser, "116(5), (5.3) buying from a non-resident"),
   (`Canteen.ITA.S248.TaxableCanadianProperty, "248(1) taxable Canadian property"),
   (`Canteen.ITA.S128_1.Emigration, "128.1(1), (4) becoming and ceasing to be resident"),
   (`Canteen.ITA.S118_62.StudentLoanInterest, "118.62 the student loan interest credit"),
   (`Canteen.ITA.S75.ReversionaryTrust, "75(2), (3) reversionary trusts"),
   (`Canteen.ITA.S107.TrustDistribution, "107(2), (2.1), (4.1) distributions of trust property"),
   (`Canteen.ITA.S104.TwentyOneYear, "104(4) the 21-year rule"),
   (`Canteen.ITA.S104.TrustIncome, "104(6), (13), (19), (21), 122(1) a trust's income, paid out or taxed"),
   (`Canteen.ITA.S146_01.HomeBuyersPlan, "146.01 the Home Buyers' Plan"),
   (`Canteen.ITA.S146_6.FirstHomeSavings, "146.6 the First Home Savings Account deduction"),
   (`Canteen.ITA.S146.RRSP, "146(1), (5), (5.1) the RRSP deduction"),
   (`Canteen.ITA.S146_3.RRIFMinimum, "146.3(1), Reg. 7308 the RRIF minimum amount"),
   (`Canteen.ITA.S13.CapitalCostAllowance, "Reg. 1100(1)(a), (2) capital cost allowance"),
   (`Canteen.ITA.S13.PassengerVehicles, "13(7)(g), (i), 67.2, 67.3, Reg. 7307 passenger vehicle limits"),
   (`Canteen.ITA.Reg4301.PrescribedRate, "Reg. 4301 the prescribed rate of interest"),
   (`Canteen.ITA.S122_7.WorkersBenefit, "122.7 the Canada workers benefit"),
   (`Canteen.ITA.S122_5.GstCredit, "122.5 the GST/HST credit"),
   (`Canteen.ITA.S96.Partnership, "96(1), 53(1)(e), 53(2)(c), 40(3.1) partnerships"),
   (`Canteen.ITA.S96.TransferToPartnership, "97(2) transferring property to a partnership"),
   (`Canteen.ITA.S100.PartnershipInterestSale, "100(1) a partnership interest sold to an exempt or non-resident person"),
   (`Canteen.ITA.S55.SafeIncome, "55(5)(a)-(e) safe income, and who is related for section 55"),
   (`Canteen.ITA.S55.Butterfly, "55(3)(b), (3.1)-(3.5), (6) butterfly reorganizations"),
   (`Canteen.ITA.S98.PartnershipWindUp, "98(2) to (7) a partnership that ceases to exist"),
   (`Canteen.ITA.S98.ResidualInterest, "98.1 a residual interest in a partnership"),
   (`Canteen.ITA.S85.PartnershipToCorporation, "85(2), (3) a partnership's property to a corporation, and the wind-up"),
   (`Canteen.ITA.S111.LossRestriction, "111(4) to (5.5) losses after a loss restriction event"),
   (`Canteen.ITA.S100.InterestDisposition, "100(2) to (5) disposing of a partnership interest"),
   (`Canteen.ITA.S87.AmalgamationContinuity, "87(2), (2.1), (2.11), (11) what an amalgamated corporation inherits"),
   (`Canteen.ITA.S184.ExcessiveElection, "184(2) to (5) Part III tax on an excessive capital dividend election"),
   (`Canteen.ITA.S83.CapitalDividendRules, "83(2.1) to (4) capital dividends on shares bought for them, late elections"),
   (`Canteen.ITA.S88.WindingUpCanadian, "88(2) winding up a Canadian corporation"),
   (`Canteen.ITA.S212.NonResidentSurplusStripping, "212.1 shares sold by a non-resident to a non-arm's length corporation"),
   (`Canteen.ITA.S20.LostSource, "20.1 borrowed money after the source of income is lost"),
   (`Canteen.ITA.S15.BenefitRules, "15(1.1) to (1.4) stock dividends, forgiven debts, relatives"),
   (`Canteen.ITA.S56.IndirectBenefits, "56(2), 246 indirect payments and conferred benefits"),
   (`Canteen.ITA.S56.ThirdPartySupport, "56.1(1) to (3), 60.1(1) to (3) support paid to others, and before the order"),
   (`Canteen.ITA.S13.BuildingAndLand, "13(21.1) a building sold with its land"),
   (`Canteen.ITA.S13.ChangeOfUse, "13(7)(a)-(e) change of use, mixed use, non-arm's length transfers"),
   (`Canteen.ITA.S13.ReplacementDepreciable, "13(4), 44(2), (4)-(6) replacing depreciable property, timing"),
   (`Canteen.ITA.S248.EligibleAmount, "248(30)-(33) the eligible amount of a gift"),
   (`Canteen.ITA.S118_1.GiftDesignation, "118.1(5.4)-(7.1) designated proceeds of gifts, and art"),
   (`Canteen.ITA.S118_1.GiftsOnDeath, "118.1(4.1)-(5.2) gifts on death"),
   (`Canteen.ITA.S118_1.NonQualifyingSecurities, "118.1(13)-(16) gifts of non-qualifying securities"),
   (`Canteen.ITA.S118_1.OptionsToDonees, "118.1(19), (21)-(24) excepted gifts, options to donees"),
   (`Canteen.ITA.S118_1.ReturnedProperty, "118.1(25)-(27) property returned to a donor"),
   (`Canteen.ITA.S118_1.GiftRules, "118.1(8)-(12), (17) partnership gifts, commuters, certified values"),
   (`Canteen.ITA.S118_2.MedicalExpenseRules, "118.2(2)(b.1), (g), (h), (3), (4) attendant care, travel, reimbursements"),
   (`Canteen.ITA.S122_51.MedicalSupplement, "122.51 the refundable medical expense supplement"),
   (`Canteen.ITA.S64.DisabilitySupports, "64 the disability supports deduction"),
   (`Canteen.ITA.S118_2.MedicalExpenseList, "118.2(2) the list of medical expenses"),
   (`Canteen.ITA.S74.TrustAttribution, "74.3 property lent or transferred to a trust"),
   (`Canteen.ITA.S56.LoanAttribution, "56(4.1)-(4.3) low-interest loans"),
   (`Canteen.ITA.S125.SmallBusinessDeduction, "125(1) the small business deduction, partnerships, specified corporate income"),
   (`Canteen.ITA.S80.DebtForgiveness, "80 debt forgiveness"),
   (`Canteen.ITA.S61.DebtForgivenessRelief, "61.2-61.4 relief from the debt forgiveness inclusion"),
   (`Canteen.ITA.S80.ForgivenAmountTransfers, "80.03, 80.04 surrender gains and transferred forgiven amounts"),
   (`Canteen.ITA.S80.DeemedSettlements, "80.01 deemed settlements"),
   (`Canteen.ITA.S88.BumpDenial, "88(1)(c), (c.2)-(c.9) the bump denial"),
   (`Canteen.ITA.S112.DividendDeductionDenial, "112(2)-(2.9) the dividend deduction from non-residents, and its denials"),
   (`Canteen.ITA.S34_1.OffCalendarFiscalPeriod, "34.1, 249.1 a proprietor's off-calendar fiscal period"),
   (`Canteen.ITA.S18.InterestLimitation, "18.2 the excessive interest and financing expenses limitation"),
   (`Canteen.ITA.S31.RestrictedFarmLoss, "31 restricted farm losses"),
   (`Canteen.ITA.S34_2.StubPeriodAccrual, "34.2 a corporation's stub period accrual"),
   (`Canteen.ITA.S87.AmalgamationShares, "87(3), (5)-(7), (9) amalgamations: paid-up capital, options, obligations, triangular mergers"),
   (`Canteen.ITA.S10.Inventory, "10 valuing inventory"),
   (`Canteen.ITA.S89.LowRateIncomePool, "89(1), (8) the low rate income pool"),
   (`Canteen.ITA.S56.RestrictiveCovenants, "56.4 restrictive covenants"),
   (`Canteen.ITA.S12.Inducements, "12(1)(x) inducements and assistance, and the elections"),
   (`Canteen.ITA.S13.DepreciableLossTransfer, "13(21.2) terminal losses on transfers to affiliates"),
   (`Canteen.ITA.S18.PersonalServicesExpenses, "18(1)(p) personal services business expenses"),
   (`Canteen.ITA.S69.ShelteredDisposition, "69(11)-(13) dispositions below value to use another's deductions"),
   (`Canteen.ITA.S129.DividendRefundRules, "129(1)-(1.2), (4.1), (4.2), (6) dividend refund conditions, associated payments"),
   (`Canteen.ITA.S191.PreferredShareTax, "191.1 the tax on taxable preferred share dividends"),
   (`Canteen.ITA.S187.PartIV1, "187.2, 187.3, 123.5 Part IV.1 and the personal services business tax"),
   (`Canteen.ITA.S88.ControlTime, "88(1)(d.1)-(d.3) when control was last acquired"),
   (`Canteen.ITA.S89.GripAdditions, "89(4)-(6) additions to the general rate income pool"),
   (`Canteen.ITA.S110_6.QualifiedShares, "110.6(1) qualified small business corporation shares"),
   (`Canteen.ITA.S110_6.DeductionDenials, "110.6(6)-(11) capital gains deduction denials"),
   (`Canteen.ITA.S110_6.Additional2024, "110.6(2.2), (2.3) the additional 2024 deduction"),
   (`Canteen.ITA.S96.PartnershipAllocations, "103, 96(1.1), (2.4) partnership allocations, retired and limited partners"),
   (`Canteen.ITA.S84_1.IntergenerationalTransfer, "84.1(2.3)-(2.32), 40(1.2) intergenerational business transfers"),
   (`Canteen.ITA.S18.GroupRatio, "18.21 the EIFEL group ratio"),
   (`Canteen.ITA.S127.ScientificResearch, "37(1), 127(10.1), 127.1 SR&ED: the pool, the credit and the refund"),
   (`Canteen.ITA.S28.CashMethod, "28 the cash method for farming and fishing"),
   (`Canteen.ITA.S125_1.ManufacturingProcessing, "125.1, ITR 5200-5202 manufacturing and processing profits"),
   (`Canteen.ITA.S66.ResourcePools, "66.1, 66.2, 66.4 resource expense pools"),
   (`Canteen.ITA.S66.FlowThroughShares, "66(12.6)-(12.73), 211.91 flow-through shares"),
   (`Canteen.ITA.S17.NonResidentDebt, "17 amounts owed by non-residents"),
   (`Canteen.ITA.S212_3.ForeignAffiliateDumping, "212.3 foreign affiliate dumping"),
   (`Canteen.ITA.S91.ForeignAccrualPropertyIncome, "95(1), 91, 92(1), 113(1) FAPI and surplus dividends"),
   (`Canteen.ITA.S126.ForeignTaxCredit, "126 foreign tax credits"),
   (`Canteen.ITA.S247.TransferPricing, "247 transfer pricing"),
   (`Canteen.ITA.S69.InadequateConsideration, "69(1) inadequate consideration"),
   (`Canteen.ITA.S245.GeneralAntiAvoidance, "245 the general anti-avoidance rule"),
   (`Canteen.ITA.S219.BranchTax, "219 the branch tax"),
   (`Canteen.ITA.S15.BackToBackLoans, "15(2.16)-(2.192), (2.2)-(2.4) back-to-back loans and exceptions"),
   (`Canteen.ITA.S13.GovernmentAssistance, "13(7.1), (7.2), 12(1)(t) assistance and credits reduce capital cost"),
   (`Canteen.ITA.S93.AffiliateShareDisposition, "93(1), (2.01) foreign affiliate share dispositions"),
   (`Canteen.ITA.S237_3.MandatoryDisclosure, "237.3, 237.4, 237.5 mandatory disclosure"),
   (`Canteen.ITA.S95.AffiliateIncomeCharacter, "95(1), 95(2)(a) active and passive affiliate income"),
   (`Canteen.ITA.S85_1.ShareForShare, "85.1 share-for-share exchanges"),
   (`Canteen.ITA.S143_3.ExpenditureLimits, "143.3, 143.4 options, shares and contingent amounts"),
   (`Canteen.ITA.S18.HybridMismatch, "18.4, 12.7 hybrid mismatch arrangements"),
   (`Canteen.ITA.S79.SurrenderSeizure, "79, 79.1 surrenders and seizures"),
   (`Canteen.ITA.S21.CapitalizedInterest, "21 capitalized borrowing costs"),
   (`Canteen.ITA.S87.AmalgamationDeemings, "87(1.1), (1.2), (4.1)-(4.4) amalgamation deemings"),
   (`Canteen.ITA.S88.WindingUpContinuity, "88(1)(e.1)-(f) winding-up continuity"),
   (`Canteen.ITA.S87.ForeignMerger, "87(8)-(8.2), (10) foreign mergers"),
   (`Canteen.ITA.S87.AmalgamationPools, "87(2)(h), (i), (l), (m), (v), (z) amalgamation pools"),
   (`Canteen.ITA.S127.ControlChange, "37(6.1), 127(9.1), (9.2) SR&ED after a change of control"),
   (`Canteen.ITA.S18.InventoryLossSuspension, "18(13)-(16) suspended inventory losses"),
   (`Canteen.ITA.S125.CcpcStatus, "125(7), 248(1) CCPC and substantive CCPC"),
   (`Canteen.ITA.S13.GoodwillClass, "13(34)-(39), 20(1)(b) goodwill and class 14.1"),
   (`Canteen.ITA.S181.TaxableCapital, "181.2 taxable capital employed in Canada"),
   (`Canteen.ITA.S125.AdjustedInvestmentIncome, "129(4), 125(7) aggregate and adjusted aggregate investment income"),
   (`Canteen.ITA.S125_4.FilmCredits, "125.4, 125.5 film and video credits"),
   (`Canteen.ITA.S127_45.CleanTechnology, "127.45, 127.46 clean technology credit"),
   (`Canteen.ITA.S127_48.CleanHydrogen, "127.48 clean hydrogen credit"),
   (`Canteen.ITA.S127_44.CarbonCapture, "127.44, 211.92 CCUS credit and recovery"),
   (`Canteen.ITA.S127_491.CleanElectricity, "127.491 clean electricity credit"),
   (`Canteen.ITA.S127_49.CleanManufacturing, "127.49, 127.47 clean manufacturing credit"),
   (`Canteen.ITA.S127.CreditCarryover, "127(5), 127(9) credit carryover"),
   (`Canteen.ITA.S127.InvestmentCredits, "127(9) Atlantic and apprenticeship credits"),
   (`Canteen.ITA.S66.ForeignResource, "66.21 foreign resource expenses"),
   (`Canteen.ITA.S66.SuccessorPools, "66.7(3)-(5), (10) successor resource pools"),
   (`Canteen.ITA.S13.ImmediateExpensing, "ITR 1100(0.1), 1104(3.1) immediate expensing"),
   (`Canteen.ITA.S13.RentalPropertyCca, "ITR 1100(11), 1101(1ac) rental property CCA"),
   (`Canteen.ITA.S13.LeasingPropertyCca, "ITR 1100(1.1), (15) leasing property CCA"),
   (`Canteen.ITA.S125.BusinessCharacter, "125(7) specified investment business and active business"),
   (`Canteen.ITA.S90.UpstreamLoans, "90(6)-(15) upstream loans"),
   (`Canteen.ITA.S78.UnpaidAmounts, "78 unpaid amounts"),
   (`Canteen.ITA.S249.DeemedYearEnd, "249(3.1), (4) deemed year-ends; short years"),
   (`Canteen.ITA.S219.CorporateEmigration, "128.1(4), 219.1 corporate emigration"),
   (`Canteen.ITA.S13.AvailableForUse, "13(26)-(32) available-for-use rules"),
   (`Canteen.ITA.S20.DebtTransfers, "20(14), (21), 18(9.1) debt transfers and prepayment"),
   (`Canteen.ITA.S13.LeasedPropertyAcquisitions, "13(5)-(5.4) reclassification and leased property"),
   (`Canteen.ITA.S157.CorporateInstalments, "157, 161(4.1) corporate instalments"),
   (`Canteen.ITA.Reg5900.SurplusOrdering, "ITR 5900, 5901 surplus ordering"),
   (`Canteen.ITA.S227.SourceDeductions, "227(8), (9), 227.1 source deductions and directors"),
   (`Canteen.ITA.S261.FunctionalCurrency, "261 functional currency reporting"),
   (`Canteen.ITA.S66.LimitedPartnerResource, "66.8 limited partners' resource expenses"),
   (`Canteen.ITA.S39.ForeignExchange, "39(2), 40(10), (11) foreign exchange"),
   (`Canteen.ITA.S95.BaseErosion, "95(2)(a.1)-(a.4), (b) base erosion"),
   (`Canteen.ITA.S135.PatronageDividends, "135 patronage dividends"),
   (`Canteen.ITA.S39.UpstreamLoanCurrency, "39(2.1)-(2.3) upstream loan currency"),
   (`Canteen.ITA.S20.LeaseCancellation, "18(1)(q), 20(1)(z), (z.1) lease cancellation"),
   (`Canteen.ITA.S95.AffiliateReorganizations, "95(2)(c)-(e) affiliate reorganizations"),
   (`Canteen.ITA.S190.FinancialInstitutionsCapitalTax, "Part VI financial institutions capital tax"),
   (`Canteen.ITA.Reg5900.SurplusAccounts, "ITR 5907(1) surplus accounts"),
   (`Canteen.ITA.S37.ResearchExpenditures, "37(8), 127(9), ITR 2900 SR&ED expenditures"),
   (`Canteen.ITA.S135.CooperativeShares, "135.1 tax deferred cooperative shares"),
   (`Canteen.ITA.S137.CreditUnions, "137 credit unions"),
   (`Canteen.ITA.S13.ClassRules, "ITR 1101(1), 1102(14) class rules"),
   (`Canteen.ITA.S127.ResearchCreditRecapture, "127(27)-(35) SR&ED credit recapture"),
   (`Canteen.ITA.S95.AffiliateGainCurrency, "95(2)(f)-(i) affiliate gains and currency"),
   (`Canteen.ITA.S127.CarbonRebate, "127.421 carbon rebate"),
   (`Canteen.ITA.S127.RelatedSupplies, "127(11.5)-(11.8) related SR&ED supplies"),
   (`Canteen.ITA.S142.FinancialInstitutionDebt, "142.4, 142.5 financial institution debt"),
   (`Canteen.ITA.S142.DebtAccrual, "142.3, ITR 9102 debt accrual"),
   (`Canteen.ITA.S142.FinancialInstitutions, "142.2 financial institutions"),
   (`Canteen.ITA.S147.EmployerPensionContributions, "147.2 employer RPP contributions"),
   (`Canteen.ITA.S127.AssistanceRepayments, "127(18)-(20), (10.7) assistance repayment"),
   (`Canteen.ITA.S161.LateTax, "161, 163.1 interest and penalties"),
   (`Canteen.ITA.S233.ForeignReporting, "233.3, 233.4 foreign reporting"),
   (`Canteen.ITA.S250.CorporateResidence, "250(4) corporate residence"),
   (`Canteen.ITA.S138.InsuranceReserves, "138 insurance reserves"),
   (`Canteen.ITA.S142.MarkToMarketChanges, "142.6 mark-to-market changes"),
   (`Canteen.ITA.S212.DeemedResidence, "212(13.1) Part XIII deemed residence"),
   (`Canteen.ITA.S138.DesignatedInsuranceProperty, "138(9) designated insurance property"),
   (`Canteen.ITA.S219.InsurerBranchTax, "219(4)-(8) insurer branch tax"),
   (`Canteen.ITA.S131.MutualFundCorporations, "131 mutual fund corporations"),
   (`Canteen.ITA.S260.SecuritiesLending, "260 securities lending"),
   (`Canteen.ITA.S88.WindingUpLosses, "88(1.1), (1.2) winding-up losses"),
   (`Canteen.ITA.S18.LandAndSoftCosts, "18(2)-(3.3) land and soft costs"),
   (`Canteen.ITA.S16_1.LeaseElection, "16.1 lease election"),
   (`Canteen.ITA.S18_1.MatchableExpenditures, "18.1 matchable expenditures"),
   (`Canteen.ITA.S143_2.TaxShelterInvestments, "143.2 tax shelter investments"),
   (`Canteen.ITA.S80.DistressPreferredShares, "80.02 distress preferred shares"),
   (`Canteen.ITA.S125_6.JournalismLabourCredit, "125.6 journalism labour credit"),
   (`Canteen.ITA.S183_1.DividendSubstitutes, "183.1 dividend substitutes"),
   (`Canteen.ITA.S125_2.ZeroEmissionManufacturing, "125.2 zero-emission manufacturing"),
   (`Canteen.ITA.S94_1.OffshoreInvestmentFunds, "94.1 offshore investment funds"),
   (`Canteen.ITA.S80_3.LivestockDeferral, "80.3 livestock deferral"),
   (`Canteen.ITA.S125_7.WageSubsidy, "125.7 wage subsidy"),
   (`Canteen.ITA.S125_7.RentSubsidy, "125.7(2.1) rent subsidy"),
   (`Canteen.ITA.S125_7.RecoveryHiring, "125.7(2.2) recovery hiring"),
   (`Canteen.ITA.S122_1.SiftEntities, "122.1 SIFT trusts and partnerships"),
   (`Canteen.ITA.S20_3.WeakCurrencyDebt, "20.3 weak currency debt"),
   (`Canteen.ITA.S144_1.EmployeeHealthTrusts, "144.1 employee life and health trusts"),
   (`Canteen.ITA.S94_2.CommercialTrusts, "94.2 commercial trusts"),
   (`Canteen.ITA.S160.TransfereeLiability, "160 transferee liability"),
   (`Canteen.ITA.S125_7.ExecutiveCompensation, "125.7(14) executive pay repayment"),
   (`Canteen.ITA.S211.LifeInvestmentIncome, "211.1 life investment income tax"),
   (`Canteen.ITA.S139_1.Demutualization, "139.1 demutualization"),
   (`Canteen.ITA.Reg400.ProvincialAllocation, "124/ITR 400 provincial allocation"),
   (`Canteen.ITA.Reg2600.IndividualAllocation, "120/ITR 2600 individual allocation"),
   (`Canteen.ITA.S256_1.AttributeTrading, "256.1 attribute trading"),
   (`Canteen.ITA.S214.DeemedPayments, "214 deemed payments to non-residents"),
   (`Canteen.ITA.S191.ExcludedDividends, "191 excluded dividends"),
   (`Canteen.ITA.S70.FarmFishingRollover, "70(9)/73(3) farm rollover"),
   (`Canteen.ITA.S212.BackToBack, "212(3.1) back-to-back"),
   (`Canteen.ITA.S18.StapledSecurities, "18.3 stapled securities"),
   (`Canteen.ITA.S127_46.LabourRequirements, "127.46 labour requirements"),
   (`Canteen.ITA.S127_44.CcusRecovery, "211.92 CCUS recovery"),
   (`Canteen.ITA.S18.ThinCapExtensions, "18(6) thin cap extensions"),
   (`Canteen.ITA.S110_6.QsbcRules, "110.6(14) QSBC rules"),
   (`Canteen.ITA.S66.SuccessorRules, "66.7 successor rules"),
   (`Canteen.ITA.S93.PartnershipAffiliates, "93(2.11) FA partnership rules"),
   (`Canteen.ITA.S95.AffiliateStatus, "95(1) affiliate status"),
   (`Canteen.ITA.S95.FapiInstitutions, "95(2.44) bank affiliate rules"),
   (`Canteen.ITA.S13.CcaAcquisitions, "13(40) CCA acquisitions"),
   (`Canteen.ITA.S127.PartnershipCredits, "127(8) partnership credits"),
   (`Canteen.ITA.S127.ResearchTransfers, "127(13) SR&ED transfers"),
   (`Canteen.ITA.S18.HybridExtensions, "113(5) hybrid dividends"),
   (`Canteen.ITA.S18.EifelRules, "18.2(19) EIFEL details"),
   (`Canteen.ITA.S96.PartnershipRules, "96(2.7) partnership rules"),
   (`Canteen.ITA.S37.ResearchRules, "37(1.5) SR&ED rules"),
   (`Canteen.ITA.S129.RefundTiming, "129(5) opening ERDTOH"),
   (`Canteen.ITA.S89.AccountResets, "89(7) 2006 opening GRIP"),
   (`Canteen.ITA.S247.TransferPricingRules, "247(5) gross revenue"),
   (`Canteen.ITA.S86_1.ForeignSpinOff, "86.1 foreign spin-offs"),
   (`Canteen.ITA.S12.AccrualRules, "12(3) interest accrual"),
   (`Canteen.ITA.S20.LendingReserves, "20(1)(l)(ii) lenders reserve"),
   (`Canteen.ITA.S20.DeductionRules, "20(5) land mortgages"),
   (`Canteen.ITA.S66.FlowThroughRules, "66(12.601) CDE as CEE"),
   (`Canteen.ITA.S66.ResourceAdjustments, "66(12.1) receivables"),
   (`Canteen.ITA.S66.ResourcePoolRules, "66.3 resource shares"),
   (`Canteen.ITA.S127.CreditRules, "127(1) logging credit"),
   (`Canteen.ITA.S53.ForgivenBaseCarryover, "53(4) g.1 carry-over"),
   (`Canteen.ITA.S218_2.BranchInterestTax, "218.2 branch interest tax"),
   (`Canteen.ITA.S212_3.DumpingRules, "212.3(10) investment"),
   (`Canteen.ITA.S18.StraddleLosses, "18(19) straddle loss"),
   (`Canteen.ITA.S18.PrepaidInterest, "18(9.2) prepaid interest"),
   (`Canteen.ITA.S85_1.ForeignShareExchange, "85.1(5) foreign share exchanges"),
   (`Canteen.ITA.S128_1.CorporateImmigration, "128.1(2) corporate immigration"),
   (`Canteen.ITA.S18.ThinCapAttribution, "18(5.3) thin cap attribution"),
   (`Canteen.ITA.S111.LossRules, "111(9) non-resident losses"),
   (`Canteen.ITA.S183_3.RepurchaseTax, "183.3 equity repurchase tax"),
   (`Canteen.ITA.S123_6.BankSurtax, "123.6 bank surtax"),
   (`Canteen.ITA.S127_48.HydrogenRules, "127.48(22) hydrogen recapture"),
   (`Canteen.ITA.S127_491.ElectricityRules, "127.491 electricity rules"),
   (`Canteen.ITA.S127_45.TechnologyRules, "127.45(17) partnership recapture"),
   (`Canteen.ITA.S127_44.CcusRules, "127.44(4) CCUS development credit"),
   (`Canteen.ITA.S127_49.ManufacturingRules, "127.49(2.1) critical mineral certification"),
   (`Canteen.ITA.S91.FapiTiming, "91(1.2) FAPI stub period"),
   (`Canteen.ITA.S90.AffiliateDistributions, "90(2) affiliate dividends"),
   (`Canteen.ITA.S126.ForeignTaxRestrictions, "126(4.2) short holdings"),
   (`Canteen.ITA.S10_1.DerivativesMarkToMarket, "10.1 derivatives election"),
   (`Canteen.ITA.S212.WithholdingRest, "212(19) dealers tax"),
   (`Canteen.ITA.S135.PatronageRules, "135(4) patronage allocation"),
   (`Canteen.ITA.S130_1.MortgageInvestment, "130.1 MICs"),
   (`Canteen.ITA.S66.ExplorationRules, "66(10.4) joint exploration"),
   (`Canteen.ITA.S142_7.ForeignBankBranch, "142.7 branch conversion"),
   (`Canteen.ITA.S211_6.EnvironmentalTrust, "211.6 environmental trusts"),
   (`Canteen.ITA.S27_1.EmissionsAllowances, "27.1 emissions allowances"),
   (`Canteen.ITA.S138.InsuranceTransfers, "138(11.5) insurance transfers"),
   (`Canteen.ITA.S138.MultinationalInsurers, "138(2) multinational insurers"),
   (`Canteen.ITA.S138.TransitionContinuity, "138(20) transition continuity"),
   (`Canteen.ITA.S131.FundSwitches, "131(4.1) fund switches"),
   (`Canteen.ITA.S93_4.ForeignAccrualBusinessIncome, "93.4 FABI"),
   (`Canteen.ITA.S93_2.ForeignEntityShares, "93.3 specified trusts"),
   (`Canteen.ITA.S209.CarvedOutIncome, "209 carved-out income"),
   (`Canteen.ITA.S249.TaxationYear, "249(1) taxation years"),
   (`Canteen.ITA.S79.SurrenderDefinitions, "79(1) surrender definitions"),
   (`Canteen.ITA.S115_2.InvestmentServices, "115.2 investment services"),
   (`Canteen.ITA.S19.Advertising, "19 foreign advertising"),
   (`Canteen.ITA.S80_1.ExpropriationAssets, "80.1 expropriation assets"),
   (`Canteen.ITA.S76.PaymentInKind, "76 payment in kind"),
   (`Canteen.ITA.S67_7.DeniedOutlays, "67.7 short-term rentals"),
   (`Canteen.ITA.S9.BusinessIncome, "9 business income"),
   (`Canteen.ITA.S237_4.DisclosureFiling, "237.4 disclosure filing"),
   (`Canteen.ITA.S237_1.TaxShelters, "237.1 tax shelters"),
   (`Canteen.ITA.S97.PartnershipTransfers, "97 partnership transfers"),
   (`Canteen.ITA.S116.ClearanceCertificates, "116 clearance certificates"),
   (`Canteen.ITA.S215.PartXIIIRemittance, "215 withholding"),
   (`Canteen.ITA.S132_2.MutualFundMergers, "132.2 fund mergers"),
   (`Canteen.ITA.S132_11.FundYearEnd, "132.11 Dec 15 year-end"),
   (`Canteen.ITA.S137_1.DepositInsurers, "137.1 deposit insurers"),
   (`Canteen.ITA.S210_2.DesignatedBeneficiaries, "210.2 Part XII.2"),
   (`Canteen.ITA.S227.WithholdingTrust, "227 withholding trust"),
   (`Canteen.ITA.S153.SourceWithholding, "153 withholding"),
   (`Canteen.ITA.S161.InstalmentInterest, "161 interest"),
   (`Canteen.ITA.S163.FalseStatements, "163 penalties"),
   (`Canteen.ITA.S162.InformationReturnPenalties, "162 information returns"),
   (`Canteen.ITA.S49.Options, "49 options"),
   (`Canteen.ITA.S233_8.CountryByCountry, "233.8 country-by-country"),
   (`Canteen.ITA.S144.ProfitSharing, "144 EPSPs"),
   (`Canteen.ITA.S233_1.RelatedNonResidents, "233.1 233.2 returns"),
   (`Canteen.ITA.S20_01.PlanDeductions, "20.01 32.1 plans"),
   (`Canteen.ITA.S138_1.SegregatedFunds, "138.1 segregated funds"),
   (`Canteen.ITA.S20_2.ForeignBankInterest, "20.2 foreign banks"),
   (`Canteen.ITA.S181_3.FinancialInstitutionCapital, "181.3 FI capital"),
   (`Canteen.ITA.S143.Congregations, "143 congregations"),
   (`Canteen.ITA.S261.CurrencyTransitions, "261 transitions"),
   (`Canteen.ITA.S152.Reassessment, "152 reassessment"),
   (`Canteen.ITA.S165.Objections, "165 225.1 objections"),
   (`Canteen.ITA.S16.BlendedPayments, "16 blended payments"),
   (`Canteen.ITA.S59.ResourceDisposals, "59 resource disposals"),
   (`Canteen.ITA.S132.MutualFundTrusts, "132 MFTs"),
   (`Canteen.ITA.S220.TaxpayerRelief, "220 relief"),
   (`Canteen.ITA.S148.LifeInsurancePolicies, "148 life insurance"),
   (`Canteen.ITA.S12_2.PolicyAccrual, "12.2 accrual"),
   (`Canteen.ITA.S164.Refunds, "164 refunds"),
   (`Canteen.ITA.S230.BooksAndRecords, "230 records"),
   (`Canteen.ITA.S222.Collections, "222 collection"),
   (`Canteen.ITA.S163_2.ThirdPartyPenalties, "163.2 advisor penalties"),
   (`Canteen.ITA.S152.Determinations, "152 determinations"),
   (`Canteen.ITA.S7.OptionRules, "7 option limits"),
   (`Canteen.ITA.S250.InternationalShipping, "250(6) shipping"),
   (`Canteen.ITA.S156.IndividualInstalments, "156 instalments"),
   (`Canteen.ITA.S125_4.FilmCreditRules, "125.4 film rules"),
   (`Canteen.ITA.S222.CollectionMeasures, "223 collection measures"),
   (`Canteen.ITA.S138_1.SegregatedFundMergers, "138.2 fund mergers"),
   (`Canteen.ITA.S128_2.CorporateMigration, "128.2 migration"),
   (`Canteen.ITA.S110_6.ExemptionLimits, "110.6 limits"),
   (`Canteen.ITA.S248.SalesTaxCredits, "248 ITCs"),
   (`Canteen.ITA.S248.GeneralRules, "248 general rules"),
   (`Canteen.ITA.S248.SubstitutionAndSeries, "248 substitution and series"),
   (`Canteen.ITA.S239.Offences, "239 offences"),
   (`Canteen.ITA.S244.Procedure, "244 procedure"),
   (`Canteen.ITA.S127.FarmFuelCharge, "127.42 farm fuel charge"),
   (`Canteen.ITA.S127.AirQualityCredit, "127.43 air quality credit"),
   (`Canteen.ITA.S185.ShareholderLiability, "185 shareholder liability"),
   (`Canteen.ITA.S149.ExemptEntities, "149 exempt entities"),
   (`Canteen.ITA.S149.ExemptStatus, "149 exempt status"),
   (`Canteen.ITA.S169.Appeals, "169 appeals"),
   (`Canteen.ITA.S150.ReturnFiling, "150 returns"),
   (`Canteen.ITA.S160_4.RefundsAndTransfers, "160.4 insolvent transfers"),
   (`Canteen.ITA.S150_1.ElectronicFiling, "150.1 electronic filing"),
   (`Canteen.ITA.S248.InterpretationRules, "248 interpretation"),
   (`Canteen.ITA.S251_2.TrustLossRestriction, "251.2 trust LRE"),
   (`Canteen.ITA.S256.ControlExceptions, "256 control exceptions"),
   (`Canteen.ITA.S88.AffiliateLiquidation, "88 affiliate liquidation"),
   (`Canteen.ITA.S88.WindingUpRules, "88 winding-up rules"),
   (`Canteen.ITA.S87.ForeignMergerRules, "87 foreign merger rules"),
   (`Canteen.ITA.S112.FinancialInstitutionShares, "112 financial institution shares"),
   (`Canteen.ITA.S84_1.SurplusStrippingRules, "84, 84.1 surplus stripping rules"),
   (`Canteen.ITA.S186.PartIVRules, "186 Part IV rules"),
   (`Canteen.ITA.S111.ForeignCurrencyDebtLoss, "111(12) foreign currency debts"),
   (`Canteen.ITA.S125.PassiveGrindAssociation, "125 deemed association for the grind"),
   (`Canteen.ITA.S15.LoanBenefitRules, "15, 80.4 loan and benefit rules"),
   (`Canteen.ITA.S39.CapitalLossRules, "39 capital loss rules"),
   (`Canteen.ITA.S40.NegativeCostRules, "40 negative cost rules"),
   (`Canteen.ITA.S52.CostRules, "52 cost rules"),
   (`Canteen.ITA.S127.CreditOrdering, "126, 127 credit ordering"),
   (`Canteen.ITA.S258.ForeignPreferredDividends, "258 foreign preferred dividends"),
   (`Canteen.ITA.S20.ReserveRecoveryRules, "20, 44, 50 reserves and recoveries"),
   (`Canteen.ITA.S88.WindUpInterestCapacity, "88 interest capacity on a winding-up"),
   (`Canteen.ITA.S13.VesselClasses, "13 vessel classes"),
   (`Canteen.ITA.S253_1.LimitedPartnerRules, "253.1 limited partner rules"),
   (`Canteen.ITA.S70.FarmTrustRollovers, "70(9.1)-(14) farm trust rollovers"),
   (`Canteen.ITA.S107.TrustInterestLosses, "107(1), (1.1), (6) trust interest losses"),
   (`Canteen.ITA.S107.DistributionExceptions, "107 distribution exceptions"),
   (`Canteen.ITA.S107.SiftWindUps, "107(3), 88.1 SIFT wind-ups"),
   (`Canteen.ITA.S94.NonResidentTrusts, "94 non-resident trusts"),
   (`Canteen.ITA.S94.DeemedContributions, "94(2) deemed contributions"),
   (`Canteen.ITA.S94.ElectingContributors, "94(8.1)-(17) electing contributors"),
   (`Canteen.ITA.S110_6.FlowThroughGains2025, "110.6(32), (33) 2025 flow-through gains"),
   (`Canteen.ITA.S212.BackToBackLinks, "212(3.8)-(3.94) back-to-back links"),
   (`Canteen.ITA.S218.ParentLendingSubsidiary, "218 parent lending subsidiary"),
   (`Canteen.ITA.S212.StrippingConduits, "212.1 conduits, 214(18)"),
   (`Canteen.ITA.S80.ForgivenessRemnants, "80 forgiveness remnants"),
   (`Canteen.ITA.S142.InsurerTransition, "142.51 insurer transition"),
   (`Canteen.ITA.S85.RolloverElections, "85(6)-(9) elections, 212.2"),
   (`Canteen.ITA.S94.NonResidentTrustLimits, "94(4)-(15) non-resident trust limits"),
   (`Canteen.ITA.S15.ForeignDivisions, "15(1.5), (2.12)-(2.15) foreign divisions"),
   (`Canteen.ITA.S85.CostContinuity, "85(5), 87(2.12), 186(5) continuity"),
   (`Canteen.ITA.S80.SyntheticDispositions, "80.6, 40(3.14) synthetic dispositions"),
   (`Canteen.ITA.S218_3.PropertyFundInvestors, "218.3 Part XIII.2"),
   (`Canteen.ITA.S48_1.GoingPublicElection, "48.1 going-public election"),
   (`Canteen.ITA.S73.FamilyFarmRules, "73(2), 70(9.8), 75.1 family farm rules"),
   (`Canteen.ITA.S67_7.RentalRelief2024, "67.7(3), (4) 2024 rental relief"),
   (`Canteen.ITA.S127.RefundAssociation, "127.1(2.2), (2.3) refund association"),
   (`Canteen.ITA.S88.WindUpPartnerships, "88(1)(d)(ii.1) partnership bump"),
   (`Canteen.ITA.S212.RoyaltyWithholding, "212(1)(d) royalty withholding"),
   (`Canteen.ITA.S20.WarrantyReserves, "20(1)(m.1), (6), (7) warranty reserves"),
   (`Canteen.ITA.S125.BusinessLimitAllocation, "125(4), (5)(a) business limit allocation"),
   (`Canteen.ITA.S89.GripRemnants, "89(1) GRIP E (b), B"),
   (`Canteen.ITA.S18.PrepaidResearch, "18(9)(d), (e) prepaid research"),
   (`Canteen.ITA.S7.OptionDispositions, "7(1)(b)-(e) option dispositions"),
   (`Canteen.ITA.S82.DividendAdjustments, "82(1)(e), 185.1(4) dividend adjustments"),
   (`Canteen.ITA.S216.CorporateRentalElection, "216(1) corporate rental election"),
   (`Canteen.ITA.S68.ConsiderationAllocation, "68 allocation of consideration"),
   (`Canteen.ITA.S34_2.StubShortfall, "34.3 income shortfall adjustment"),
   (`Canteen.ITA.S67.JointVehiclesAndFines, "67.4, 67.6 joint vehicles and fines"),
   (`Canteen.ITA.S101.PartnershipFarmland, "101 partnership farmland"),
   (`Canteen.ITA.S256.ControlAcquisition, "256(7), (8) acquisition of control"),
   (`Canteen.ITA.S96.AtRiskReductions, "96(2.1), (2.3) at-risk reductions"),
   (`Canteen.ITA.S212.OtherBusinessWithholding, "212(1)(e), (g), (i) withholding"),
   (`Canteen.ITA.S97.PartnershipTransferBenefit, "97(2) with 85(1)(e.2)"),
   (`Canteen.ITA.S214.InterestDividendDesignation, "214(16)(b) designation"),
   (`Canteen.ITA.S12.BadDebtRecovery, "12(1)(i.1) recoveries"),
   (`Canteen.ITA.S13.ReacceleratedIncentive, "ITR 1100(2) A.1, B.1"),
   (`Canteen.ITA.S13.VehicleDisposition, "Class 10.1 disposals"),
   (`Canteen.ITA.S13.CostStepAndTerminalLoss, "13(7)(e)(iii), (f); 20(16.1)"),
   (`Canteen.ITA.S191.LiabilityTransfer, "191.3 agreements"),
   (`Canteen.ITA.S66.ResourceControlTiming, "66(11.4) timing"),
   (`Canteen.ITA.S66.ForeignExplorationDeduction, "66(4) FEDE"),
   (`Canteen.ITA.S190.InsurerAndForeignBankCapital, "Part VI life insurers, foreign banks"),
   (`Canteen.ITA.S95.ParticipatingPercentage, "Participating percentage"),
   (`Canteen.ITA.Reg5900.AffiliateBusinessLocation, "Affiliate business location"),
   (`Canteen.ITA.Reg5900.SurplusEntitlement, "Surplus entitlement, tax-free surplus"),
   (`Canteen.ITA.S95.QualifyingParticipants, "Qualifying members, shareholders"),
   (`Canteen.ITA.S95.IntraGroupCurrency, "Intra-group currency"),
   (`Canteen.ITA.S95.AffiliateRegulatedBusiness, "Debt trading, regulated businesses"),
   (`Canteen.ITA.Reg5900.ElectedDividend, "93(1) elected dividend"),
   (`Canteen.ITA.Reg5900.SurplusReorganizations, "Surplus reorganizations"),
   (`Canteen.ITA.Reg5900.SurplusMergers, "Surplus on mergers"),
   (`Canteen.ITA.Reg5900.AffiliatesThroughPartnerships, "Affiliates through partnerships"),
   (`Canteen.ITA.S127.PrescribedInvestmentProperty, "Prescribed ITC property"),
   (`Canteen.ITA.S104.EligibleGains, "Eligible trust gains"),
   (`Canteen.ITA.S12.DerivativeForwards, "Derivative forward agreements"),
   (`Canteen.ITA.S20.IncomeAndDeductionItems, "Remaining business items"),
   (`Canteen.ITA.S110_6.EmployeeOwnershipExemption, "Employee ownership exemption"),
   (`Canteen.ITA.S157.InstalmentBases, "Instalment bases"),
   (`Canteen.ITA.Reg400.PermanentEstablishment, "Permanent establishment"),
   (`Canteen.ITA.S248.PreferredShareDefinitions, "Preferred share definitions"),
   (`Canteen.ITA.S248.DispositionAndCostAmount, "Disposition and cost amount"),
   (`Canteen.ITA.S112.DividendRentalArrangements, "Dividend rental arrangements"),
   (`Canteen.ITA.S66.ResourceExpenseKinds, "Resource expense kinds"),
   (`Canteen.ITA.S127.MiningExplorationCredits, "Mining exploration credits"),
   (`Canteen.ITA.S18.HybridDefinitions, "Hybrid definitions"),
   (`Canteen.ITA.S18.AdjustedTaxableIncome, "Adjusted taxable income"),
   (`Canteen.ITA.S129.ForeignInvestmentIncome, "Foreign investment income"),
   (`Canteen.ITA.S18.ExcludedInterest, "Excluded interest"),
   (`Canteen.ITA.S95.SpecifiedPersons, "Specified persons"),
   (`Canteen.ITA.S66.AcceleratedExpenses, "Accelerated expenses"),
   (`Canteen.ITA.S125_1.ManufacturingAdjustments, "M&P adjustments"),
   (`Canteen.ITA.S13.PropertyInClasses, "Property in classes"),
   (`Canteen.ITA.S13.ClassElections, "Class elections"),
   (`Canteen.ITA.S127.QualifiedProperty, "Qualified property"),
   (`Canteen.ITA.S66.FlowThroughShareDefinition, "Flow-through share definition"),
   (`Canteen.ITA.S125_4.CanadianProduction, "Canadian production"),
   (`Canteen.ITA.S13.ExemptLeasingProperty, "Exempt leasing property"),
   (`Canteen.ITA.S110_6.PrescribedShares, "Prescribed shares 110.6"),
   (`Canteen.ITA.S17.PertinentLoans, "Pertinent loans"),
   (`Canteen.ITA.S22.CeasingBusiness, "Ceasing a business"),
   (`Canteen.ITA.S32.AgentsAndProspectors, "Agents and prospectors"),
   (`Canteen.ITA.S12.PrescribedDebtAccrual, "Prescribed debt accrual"),
   (`Canteen.ITA.S130.SpecialCorporations, "Investment and cooperative corporations"),
   (`Canteen.ITA.S89.CorporationClasses, "Canadian, private and public corporations"),
   (`Canteen.ITA.S20.MiningTaxes, "Provincial mining taxes"),
   (`Canteen.ITA.S138.InsurerCarryingCost, "A life insurer's carrying cost"),
   (`Canteen.ITA.S18.AutomobileAllowances, "Automobile allowances"),
   (`Canteen.ITA.S20.SurveyReserve, "Survey reserves"),
   (`Canteen.ITA.S95.InsuranceSwaps, "Insurance swaps"),
   (`Canteen.ITA.S126.ForeignOilGas, "Foreign oil and gas production taxes"),
   (`Canteen.ITA.S142.ResidualAmortization, "Spreading a financial institution's residual gain or loss"),
   (`Canteen.ITA.S142.PrescribedMarkToMarket, "Prescribed persons and property of the financial institution rules"),
   (`Canteen.ITA.S142.DebtAccrualAdjustments, "Adjusting a financial institution's accrued return on debt"),
   (`Canteen.ITA.S20.DesignatedCountryReserve, "A bank's prescribed reserve for designated-country exposures"),
   (`Canteen.ITA.S10.PrescribedInventory, "The prescribed manner of valuing inventory and livestock"),
   (`Canteen.ITA.S95.AffiliateComputation, "Computing a foreign affiliate's income"),
   (`Canteen.ITA.S13.HalfYearTransfers, "Straddle years and transfers outside the half-year rule"),
   (`Canteen.ITA.S13.SpecifiedEnergyProperty, "Specified energy property"),
   (`Canteen.ITA.S13.LeasingPropertyRules, "Leasing property, computer tax shelters, patents and sidings"),
   (`Canteen.ITA.S13.LeaseholdsAndLimitedLife, "Leaseholds, limited-life property and Class 14.1"),
   (`Canteen.ITA.S12.ResidualBusinessRules, "Five small business rules"),
   (`Canteen.ITA.S13.UnitsOfProduction, "Units-of-production allowances"),
   (`Canteen.ITA.S110_1.CorporateGiftRules, "Corporate gift rules"),
   (`Canteen.ITA.S128.CorporateBankruptcy, "Corporate bankruptcy"),
   (`Canteen.ITA.S88.AmalgamationControl, "Amalgamation and control"),
   (`Canteen.ITA.S159.LegalRepresentatives, "Legal representatives"),
   (`Canteen.ITA.S186.PartIVExemptions, "Part IV exemptions"),
   (`Canteen.ITA.S66.RenewableConservation, "Renewable and conservation expense"),
   (`Canteen.ITA.S54.ResidualCorporateRules, "Residual corporate rules"),
   (`Canteen.ITA.S80.SettlementRules, "Debt settlement timing and issuers"),
   (`Canteen.ITA.S87.ContinuityDeemings, "Amalgamation and winding-up continuity deemings"),
   (`Canteen.ITA.S53.ShareCostBase, "The adjusted cost base of a share"),
   (`Canteen.ITA.S125.SpecifiedCorporateIncome, "Specified corporate income"),
   (`Canteen.ITA.S129.RefundablePortion, "Refundable portion with foreign tax credits"),
   (`Canteen.ITA.S18.EifelLossesAndLeases, "EIFEL loss add-backs and excluded leases"),
   (`Canteen.ITA.S95.NonQualifyingBusiness, "Non-qualifying countries and businesses"),
   (`Canteen.ITA.S52.StockDividendCost, "Stock dividends and converted obligations"),
   (`Canteen.ITA.S87.ContinuationPurposes, "Amalgamation continuation purposes"),
   (`Canteen.ITA.S18.EmployerArrangements, "Employer arrangements and tax under the Act"),
   (`Canteen.ITA.S40.ObligationExchange, "Obligations settled with new obligations"),
   (`Canteen.ITA.Reg5900.AccrualLossCarryover, "Foreign accrual losses and their carryover"),
   (`Canteen.ITA.S13.CommonClasses, "Schedule II classes of common business property"),
   (`Canteen.ITA.S13.AdditionalAllowances, "Purpose-built rentals and Class 29"),
   (`Canteen.ITA.S127.ResearchExclusions, "SR&ED prescribed expenditures"),
   (`Canteen.ITA.S13.CleanEnergyClasses, "Clean energy equipment classes"),
   (`Canteen.ITA.S13.InfrastructureClasses, "Infrastructure property classes"),
   (`Canteen.ITA.ITAR26.ValuationDay, "Capital property owned before 1972"),
   (`Canteen.ITA.ITCIA.TreatyInterpretation, "Reading tax treaties"),
   (`Canteen.ITA.S125_5.AccreditedProduction, "Accredited productions"),
   (`Canteen.ITA.S227.PrescribedSecurityInterest, "Mortgages ahead of the deemed trust"),
   (`Canteen.ITA.S142.ConvertibleObligations, "Convertible and amended debt obligations"),
   (`Canteen.ITA.S7.PrescribedEmployeeShare, "Prescribed employee shares"),
   (`Canteen.ITA.Reg400.ServiceSalaries, "Service salaries and credit unions"),
   (`Canteen.ITA.Reg5900.AffiliateEarnings, "Foreign affiliate earnings"),
   (`Canteen.ITA.S13.ReacceleratedStraddle, "Reaccelerated straddle years"),
   (`Canteen.ITA.S88.AffiliateElectionDeadlines, "Foreign affiliate election deadlines"),
   (`Canteen.ITA.S13.CleanEnergyCompliance, "Clean energy compliance"),
   (`Canteen.ITA.Reg5900.LiquidationSurplus, "Foreign affiliate liquidations"),
   (`Canteen.ITA.Reg5900.GroupTaxation, "Foreign consolidated groups"),
   (`Canteen.ITA.Reg5900.AffiliateEarningsRules, "Foreign affiliate earnings rules"),
   (`Canteen.ITA.Reg5900.TaxableDesignation, "Taxable surplus designations"),
   (`Canteen.ITA.S248.SalaryDeferral, "Salary deferral arrangements"),
   (`Canteen.ITA.S253.DeemedBusiness, "Deemed business in Canada"),
   (`Canteen.ITA.S67.ReasonableOutlays, "Reasonable outlays"),
   (`Canteen.ITA.S236.CorporateReturns, "Part returns, signing and officers"),
   (`Canteen.ITA.S139.Mutualization, "Insurer mutualization"),
   (`Canteen.ITA.Reg5900.ConsolidatedFat, "Consolidated foreign accrual tax"),
   (`Canteen.ITA.Reg5900.RecharacterizedPayments, "Recharacterized affiliate payments"),
   (`Canteen.ITA.Reg5900.BookDepreciation, "Book depreciation election"),
   (`Canteen.ITA.Reg5900.SurplusStubPeriods, "Surplus stub periods"),
   (`Canteen.ITA.Reg5900.SurplusGenerators, "Surplus tax credit generators"),
   (`Canteen.ITA.Reg5900.TransparentAffiliates, "Transparent affiliates"),
   (`Canteen.ITA.Reg5900.ImmigratingAffiliate, "Immigrating affiliate FAPI"),
   (`Canteen.ITA.Reg5900.GroupTransparency, "Groups and transparent affiliates"),
   (`Canteen.ITA.Reg5900.SurplusGeneralRules, "General surplus rules"),
   (`Canteen.ITA.Reg5900.DesignatedPersonExceptions, "Designated-person exceptions"),
   (`Canteen.ITA.Reg5900.FreshStartEarnings, "Fresh-start earnings"),
   (`Canteen.ITA.S149.PensionCorporations, "Pension corporations"),
   (`Canteen.ITA.S127.LoggingIncome, "Logging income"),
   (`Canteen.ITA.S181.PrescribedProportion, "Prescribed proportion"),
   (`Canteen.ITA.S27.CrownCorporations, "Federal Crown corporations"),
   (`Canteen.ITA.S20.AccessibilityOutlays, "Accessibility outlays"),
   (`Canteen.ITA.S12.PrescribedInducements, "Prescribed inducements"),
   (`Canteen.ITA.S13.ExpensingGroups, "Immediate expensing groups"),
   (`Canteen.ITA.S146_2.TaxFreeSavings, "The TFSA"),
   (`Canteen.ITA.S146_1.EducationSavings, "The RESP"),
   (`Canteen.ITA.S146_4.DisabilitySavings, "The RDSP"),
   (`Canteen.ITA.S146_3.RRIFPayments, "RRIF payments"),
   (`Canteen.ITA.S204_1.RRSPExcess, "RRSP over-contributions"),
   (`Canteen.ITA.S122_61.ChildBenefit, "Canada child benefit"),
   (`Canteen.ITA.S104.TrustDesignations, "Trust designations"),
   (`Canteen.ITA.S146.RRSPDeath, "The RRSP on death"),
   (`Canteen.ITA.S146_02.LifelongLearning, "Lifelong Learning Plan"),
   (`Canteen.ITA.S105.TrustBenefits, "Trust benefits"),
   (`Canteen.ITA.S110_7.NorthernResidents, "Northern residents"),
   (`Canteen.ITA.S122_91.TrainingCredit, "Canada training credit"),
   (`Canteen.ITA.S74.AttributionLimits, "Attribution limits"),
   (`Canteen.ITA.S118_02.DigitalNews, "Digital news credit"),
   (`Canteen.ITA.S122_9.SchoolSupplies, "School supply credit"),
   (`Canteen.ITA.S122_92.Multigenerational, "Multigenerational renovation credit"),
   (`Canteen.ITA.S118_041.HomeAccessibility, "Home accessibility credit"),
   (`Canteen.ITA.S122_5.GstSpecial, "GST credit special rules"),
   (`Canteen.ITA.S207_04.PlanInvestments, "Plan investment taxes"),
   (`Canteen.ITA.S70.DeathIncome, "Year of death income"),
   (`Canteen.ITA.S127_54.SpecialForeignCredit, "Minimum tax foreign credit"),
   (`Canteen.ITA.S104.TrustForeignIncome, "Trust foreign income"),
   (`Canteen.ITA.S60_02.RDSPRollover, "RDSP rollover"),
   (`Canteen.ITA.S147_3.PensionTransfers, "Pension transfers"),
   (`Canteen.ITA.S147.DeferredProfitSharing, "Deferred profit sharing plans"),
   (`Canteen.ITA.S147_5.PooledPension, "Pooled pension plans"),
   (`Canteen.ITA.S122_3.OverseasEmployment, "Overseas employment credit"),
   (`Canteen.ITA.S110_2.LumpSumAveraging, "Lump-sum averaging"),
   (`Canteen.ITA.S118.CreditEligibility, "Credit eligibility rules"),
   (`Canteen.ITA.S104.EstateBenefits, "Estate benefit flow-throughs"),
   (`Canteen.ITA.S107.TrustInterests, "Trust interests"),
   (`Canteen.ITA.S108.UnitTrust, "Unit trusts"),
   (`Canteen.ITA.S118.TopUpCredit, "Top-up tax credit"),
   (`Canteen.ITA.S56.Scholarships, "Scholarships"),
   (`Canteen.ITA.S6.HousingLoss, "HousingLoss"),
   (`Canteen.ITA.S6.WageLoss, "WageLoss"),
   (`Canteen.ITA.S6.BenefitsInKind, "BenefitsInKind"),
   (`Canteen.ITA.S8.EmploymentExpenses, "EmploymentExpenses"),
   (`Canteen.ITA.S8.CommissionExpenses, "CommissionExpenses"),
   (`Canteen.ITA.S8.Tradespeople, "Tradespeople"),
   (`Canteen.ITA.S8.SpecialDeductions, "SpecialDeductions"),
   (`Canteen.ITA.S6.WorkSiteBenefits, "WorkSiteBenefits"),
   (`Canteen.ITA.S5.EmploymentIncome, "EmploymentIncome"),
   (`Canteen.ITA.S147_2.EmployeePensionContributions, "EmployeePensionContributions"),
   (`Canteen.ITA.S114.PartYearResidents, "PartYearResidents"),
   (`Canteen.ITA.S56.PensionIncome, "PensionIncome"),
   (`Canteen.ITA.S110.SocialAssistance, "SocialAssistance"),
   (`Canteen.ITA.S81.VolunteerAndTravel, "VolunteerAndTravel"),
   (`Canteen.ITA.S118_8.SpousalTransfer, "SpousalTransfer"),
   (`Canteen.ITA.S118_95.CreditOrder, "CreditOrder"),
   (`Canteen.ITA.S104.DeemedResidentTrusts, "DeemedResidentTrusts"),
   (`Canteen.ITA.S108.TestamentaryTrust, "TestamentaryTrust"),
   (`Canteen.ITA.S8.ApprenticeMechanics, "ApprenticeMechanics"),
   (`Canteen.ITA.S8.TransportAndDues, "TransportAndDues"),
   (`Canteen.ITA.S6.EmployeeBenefitPlans, "EmployeeBenefitPlans"),
   (`Canteen.ITA.S8.GstAndForfeitures, "GstAndForfeitures"),
   (`Canteen.ITA.S60.LegalExpenses, "LegalExpenses"),
   (`Canteen.ITA.S56.ResearchGrants, "ResearchGrants"),
   (`Canteen.ITA.S56.RetirementCompensation, "RetirementCompensation"),
   (`Canteen.ITA.S207_5.RcaRefundableTax, "RcaRefundableTax"),
   (`Canteen.ITA.S207_8.ExcessEpsp, "ExcessEpsp"),
   (`Canteen.ITA.S60.PensionRepayments, "PensionRepayments"),
   (`Canteen.ITA.S60.OtherIncomeItems, "OtherIncomeItems"),
   (`Canteen.ITA.S147.DpspRegistration, "DpspRegistration"),
   (`Canteen.ITA.S147_5.PrppRegistration, "PrppRegistration"),
   (`Canteen.ITA.S147_5.PrppExemptIncome, "PrppExemptIncome"),
   (`Canteen.ITA.S147_5.PrppInvestments, "PrppInvestments"),
   (`Canteen.ITA.S147_3.PlanToPlanTransfers, "PlanToPlanTransfers"),
   (`Canteen.ITA.S122_5.GstOneTime, "GstOneTime"),
   (`Canteen.ITA.S207_5.RcaAdvantage, "RcaAdvantage"),
   (`Canteen.ITA.S122_8.ClimateActionIncentive, "ClimateActionIncentive"),
   (`Canteen.ITA.S122_93.PersonalSupportWorker, "PersonalSupportWorker"),
   (`Canteen.ITA.S160_2.PlanJointLiability, "PlanJointLiability"),
   (`Canteen.ITA.S146_5.AdvancedLifeAnnuity, "AdvancedLifeAnnuity"),
   (`Canteen.ITA.S205.AldaExcessTax, "AldaExcessTax"),
   (`Canteen.ITA.S217.NonResidentBenefits, "NonResidentBenefits"),
   (`Canteen.ITA.S143_1.AmateurAthleteTrust, "AmateurAthleteTrust"),
   (`Canteen.ITA.S145.SubPlans, "SubPlans"),
   (`Canteen.ITA.S159.DeathInstalments, "DeathInstalments"),
   (`Canteen.ITA.S54_1.JobRelocation, "JobRelocation"),
   (`Canteen.ITA.S127_4.LabourSponsoredCredit, "LabourSponsoredCredit"),
   (`Canteen.ITA.S127_52.MinimumTaxAdjustments, "MinimumTaxAdjustments"),
   (`Canteen.ITA.S212.PartXIIIExceptions, "PartXIIIExceptions"),
   (`Canteen.ITA.S146.RrspRegistration, "RrspRegistration"),
   (`Canteen.ITA.S146.RrspOtherRules, "RrspOtherRules"),
   (`Canteen.ITA.S146_3.RrifRules, "RrifRules"),
   (`Canteen.ITA.S146_6.FhsaAdministration, "FhsaAdministration"),
   (`Canteen.ITA.S146_2.TfsaCessation, "TfsaCessation"),
   (`Canteen.ITA.S147_4.RppAnnuityContracts, "RppAnnuityContracts"),
   (`Canteen.ITA.S147.DpspRemnants, "DpspRemnants"),
   (`Canteen.ITA.S147_1.RppRegistration, "RppRegistration"),
   (`Canteen.ITA.S148_1.FuneralArrangements, "FuneralArrangements"),
   (`Canteen.ITA.S118_1.GiftReceipts, "GiftReceipts"),
   (`Canteen.ITA.S118_5.TuitionFees, "TuitionFees"),
   (`Canteen.ITA.S108.TrustInterpretation, "TrustInterpretation"),
   (`Canteen.ITA.S122_5.GstCreditAdministration, "GstCreditAdministration"),
   (`Canteen.ITA.S122_7.CwbAdvances, "CwbAdvances"),
   (`Canteen.ITA.S3.CorporateYear, "2(2), 3, 129(4) a corporation's year, to taxable income and tax")]

/-! ## The dashboard -/

/-- Every judgment call in the transactions and examples, with where it arises. -/
def allJudgmentCalls : List (String × JudgmentCall) :=
  (Transactions.SpouseRepurchase.calls.map ("spouse repurchase", ·)) ++
  (Transactions.SiblingAndLateRepurchase.calls.map ("sibling repurchase", ·)) ++
  (Transactions.TfsaContribution.calls.map ("TFSA contribution", ·)) ++
  (Transactions.HoldcoRepurchase.calls.map ("Holdco repurchase", ·)) ++
  (Transactions.HoldcoRepurchase.friendCalls.map ("Holdco what-if", ·)) ++
  (Transactions.Crystallization.calls.map ("crystallization", ·)) ++
  (Transactions.SaleThroughHoldco.calls.map ("sale through Holdco", ·)) ++
  (Transactions.EstateFreeze.calls.map ("estate freeze", ·)) ++
  (Transactions.FamilyTrustFreeze.calls.map ("family trust freeze", ·)) ++
  (Transactions.DebtSwap.calls.map ("debt swap", ·)) ++ (Transactions.DebtSwap.lossCalls.map ("debt swap what-if", ·)) ++
  (debtCalls.map ("debt example", ·)) ++ (ruleXCalls.map ("Rule X", ·))

private def riskPos : Risk → Nat
  | .low => 15 | .medium => 50 | .high => 85

private def pct (n : Nat) : String := if n < 10 then s!"0.0{n}" else s!"0.{n}"

/-- The judgment calls as a quadrant chart: risk of answering "yes" across, "no" up. Calls in
the same place are spread out a little so each can be read. -/
def judgmentQuadrant : String := Id.run do
  let mut out := ["quadrantChart", "    title Judgment calls by risk",
    "    x-axis Low risk if yes --> High risk if yes", "    y-axis Low risk if no --> High risk if no",
    "    quadrant-1 Risky either way", "    quadrant-2 Safer to answer yes",
    "    quadrant-3 Safe either way", "    quadrant-4 Safer to answer no"]
  let mut seen : List (Nat × Nat) := []
  for (whereFrom, c) in allJudgmentCalls do
    let x0 := riskPos c.riskIfYes
    let y0 := riskPos c.riskIfNo
    let k := (seen.filter (· == (x0, y0))).length
    seen := seen ++ [(x0, y0)]
    let x := x0 + 4 * (k % 3)
    let y := y0 + 4 * (k / 3)
    out := out ++ [s!"    {c.id} in {whereFrom}: [{pct x}, {pct y}]"]
  return "\n".intercalate out

/-- The transactions' key dates, from their facts. -/
def transactionTimeline : String :=
  let ev (d : Date) (t : String) := s!"    {d} : {t}"
  "\n".intercalate [
    "timeline", "    title The transactions, by date",
    ev Transactions.SiblingAndLateRepurchase.sale.date "Sibling repurchase, the sale",
    ev (Transactions.SiblingAndLateRepurchase.lateRepurchase true).date "Sibling repurchase, buy-back on day 31",
    ev Transactions.SpouseRepurchase.sale.date "Spouse repurchase, the sale",
    ev (Transactions.SpouseRepurchase.spousePurchase true).date "Spouse repurchase, the spouse buys",
    ev Transactions.SisterCompanyRepurchase.sale.date "Sister company, Opco sells",
    ev Transactions.SisterCompanyRepurchase.sisterPurchase.date "Sister company, Sisterco buys",
    ev Transactions.TfsaContribution.contribution.date "TFSA contribution in kind",
    ev Transactions.HoldcoRepurchase.sale.date "Holdco repurchase, the sale",
    ev (Transactions.HoldcoRepurchase.holdcoPurchase true).date "Holdco repurchase, Holdco buys",
    ev ((SuspendedLoss.releaseDate Transactions.SisterCompanyRepurchase.facts).getD ⟨2026, 2, 2⟩)
      "Sister company, the suspended loss is released",
    ev ⟨2025, 6, 30⟩ "Crystallization, Opco shares to Holdco under 85(1)",
    ev Transactions.Crystallization.newcoPurchase.date "Crystallization, Holdco shares sold to Newco",
    ev ⟨2025, 9, 1⟩ "Sale through Holdco, Opco's dividends",
    ev ⟨2025, 9, 15⟩ "Sale through Holdco, the sale",
    ev ⟨2026, 4, 1⟩ "Post-mortem pipeline, the estate sells to Newco",
    ev ⟨2025, 1, 15⟩ "Estate freeze, the exchange"]

/-- The Act as encoded, section by section. Each node is a Mermaid "markdown string", so the
parentheses in citations are not read as node shapes. -/
def actMindmap : String := Id.run do
  let tree : List (Nat × String) := [
    (2, "ss. 2, 3"), (3, "income for the year: (a) to (f)"), (3, "2(2): taxable income"), (3, "a corporation's year"),
    (2, "s. 6"), (3, "6(1)(e), 6(2): automobile standby charge"),
    (2, "s. 7"), (3, "7(1)(a): the option benefit"), (3, "7(1.1): CCPC deferral"),
    (2, "s. 13"), (3, "13(21): undepreciated capital cost"), (3, "13(1): recapture"), (3, "13(7): change of use"), (3, "13(4): replacement property"), (3, "13(21.1): building and land"), (3, "Reg. 1100: rates, half-year rule, AIIP"), (3, "13(7)(g), (i): the passenger vehicle cost limit"),
    (2, "s. 15"), (3, "15(1): shareholder benefits"), (3, "15(1.1) to (1.4): stock dividends, forgiven debts, relatives"), (3, "15(2), (2.6): shareholder loans"),
    (2, "ss. 8, 18"), (3, "18(12), 8(13): work space in the home"), (3, "18(9): prepaid expenses"), (3, "18(4): thin capitalization"),
    (2, "s. 20"), (3, "20(16): terminal loss"), (3, "20(1)(j): loan repaid"), (3, "20(1)(c): interest"), (3, "20(1)(d), 20(2), (2.2): compound interest, discounts, policies"), (3, "20.1: lost sources"), (3, "20(1)(e), (e.1): financing expenses"), (3, "20(1)(l), (p), 12(1)(d), (i): doubtful and bad debts"), (3, "12(1)(a), 20(1)(m): amounts received in advance"), (3, "20(1)(n), 20(8): unpaid amounts on property sold"), (3, "20(3): refinancing"),
    (2, "ss. 38 to 41"), (3, "38: inclusion rates"), (3, "39(1): capital gains and losses"), (3, "39(4): the Canadian securities election"),
    (3, "40(1): gains and losses, reserves"), (3, "41: listed personal property"),
    (2, "s. 40"), (3, "40(2)(b): the principal residence exemption"), (3, "40(2)(g): losses that are nil"),
    (4, "(i) superficial losses"), (4, "(ii) debts"), (4, "(iii) personal-use property"),
    (4, "(iv) TFSAs, RRSPs and other plans"), (3, "40(2)(e.1): debts within a related group"),
    (3, "40(3.3) to (3.5): suspended losses"), (3, "40(3.6): shares to an affiliated corporation"), (3, "40(3): negative adjusted cost base"),
    (2, "s. 43"), (3, "43(1): part of a property"),
    (2, "s. 44"), (3, "44(1): replacement property"),
    (2, "s. 44.1"), (3, "44.1(2): small business investment rollover"),
    (2, "s. 45"), (3, "45(1): change in use"), (3, "45(2), (3), (4): the elections"),
    (2, "s. 46"), (3, "46(1), (2): the $1,000 floor"), (3, "46(3): sets"),
    (2, "s. 47"), (3, "47(1): identical properties, average cost"),
    (2, "s. 50"), (3, "50(1): bad debts, worthless shares"), (3, "50(2): bad personal-use debts"),
    (2, "s. 51"), (3, "51(1), (2): convertible property"),
    (2, "s. 53"), (3, "53(1)(f): cost of substituted property"), (3, "53(1)(f.1), (f.2): cost after 40(2)(e.1), 40(3.6)"),
    (2, "s. 54"), (3, "superficial loss"), (3, "principal residence"), (3, "personal-use property"),
    (3, "listed personal property"),
    (2, "s. 55"), (3, "55(2), (2.1): dividends over safe income"), (3, "55(3): related parties, butterflies"),
    (3, "55(5)(a)-(e): safe income, relationships"),
    (3, "55(3)(b), (3.1): butterflies"),
    (2, "ss. 67.2, 67.3"), (3, "vehicle interest and lease limits"),
    (2, "s. 67.1"), (3, "67.1(1): 50% of food and entertainment"), (3, "67.1(2): the exceptions"), (3, "67.1(3): conference fees"),
    (2, "s. 69"), (3, "69(1): not at arm's length, gifts"),
    (2, "s. 70"), (3, "70(5): deemed disposition on death"), (3, "70(6): rollover to a spouse or spousal trust"),
    (2, "s. 73"), (3, "73(1), (1.01): the spousal rollover"),
    (2, "ss. 74.1, 74.2, 74.4, 74.5"), (3, "74.1(1), (2): income attributed back"), (3, "74.1(3): repaying debt"),
    (3, "74.2(1): capital gains attributed back"), (3, "74.4(2): corporate attribution"), (3, "74.5(1) to (3): fair market value, loans for value, separation"), (3, "75(2): reversionary trusts"),
    (2, "s. 80.4"), (3, "80.4(2): deemed interest on shareholder loans"), (3, "Reg. 4301: the prescribed rate"),
    (2, "s. 82"), (3, "82(1): taxable dividends and the gross-up"),
    (2, "s. 83"), (3, "83(2): capital dividends"),
    (2, "s. 84"), (3, "84(1): paid-up capital increased"), (3, "84(2): distributions on winding-up"), (3, "84(3): redemptions, the deemed dividend"), (3, "84(4), (4.1): returns of capital"),
    (2, "s. 84.1"), (3, "84.1(1): paid-up capital, and the deemed dividend"), (3, "84.1(2): hard cost, arm's length"),
    (2, "s. 85"), (3, "85(1): the elected amount, and the cost of the consideration"), (3, "85(2.1): paid-up capital"), (3, "85(2), (3): from a partnership, and its wind-up"),
    (2, "s. 86"), (3, "86(1): share exchange in a reorganization"), (3, "86(2): benefit to a related person"),
    (2, "s. 87"), (3, "87(1): amalgamation"), (3, "87(2)(e): cost of capital property"), (3, "87(4): shareholders"), (3, "87(2), (2.1), (11): continuity, vertical amalgamations"),
    (2, "s. 88"), (3, "88(1): winding up a subsidiary"), (3, "88(1)(c), (d): the bump"), (3, "88(2): winding up a Canadian corporation"),
    (2, "s. 83"), (3, "83(2.1) to (2.4): shares bought for the dividend"), (3, "83(3), (4): late elections"),
    (2, "s. 184"), (3, "184(2) to (5): Part III tax"),
    (2, "s. 89"), (3, "89(1): capital dividend account"), (3, "89(1): general rate income pool"),
    (2, "s. 125"), (3, "125(2), (3): the business limit, shared"), (3, "125(5.1): the capital and passive income grinds"), (3, "125(7): adjusted aggregate investment income"),
    (2, "s. 96"), (3, "96(1): partnership income allocated"), (3, "40(3.1): a limited partner's negative cost"), (3, "97(2): the partnership rollover"), (3, "100(1): sale to an exempt or non-resident person"), (3, "100(2) to (5): the gain, an heir, the stop-loss, later payments"),
    (3, "98(1): a partnership winding up"), (3, "98(2): property to a partner at value"), (3, "98(3), (5): a partnership wound up"), (3, "98(6): a continuing partnership"), (3, "98.1: a residual interest"),
    (2, "s. 104"), (3, "104(4): the 21-year deemed disposition"), (3, "104(6), (13): income paid out"), (3, "104(19), (21): designations"),
    (2, "s. 107"), (3, "107(2): the rollover to a beneficiary"), (3, "107(4.1): not after 75(2)"),
    (2, "s. 110.1"), (3, "110.1(1)(a), (c), (d): a corporation's gifts"),
    (2, "s. 110.6"), (3, "qualified small business corporation share"), (3, "annual and cumulative gains limits"),
    (3, "110.6(2.1): the deduction"),
    (2, "s. 110"), (3, "110(1)(d), (d.1): the option deduction"),
    (2, "s. 111"), (3, "111(8): net capital loss"), (3, "111(1)(b), (1.1): deduction"), (3, "111(8): non-capital loss"), (3, "111(1)(a), (3): its deduction, oldest first"), (3, "111(4) to (5.5): after a loss restriction event"),
    (2, "s. 112"), (3, "112(1): intercorporate dividend deduction"), (3, "112(3), (3.01): the stop-loss on shares"),
    (2, "ss. 56, 56.1, 60"), (3, "56.1(4): support amount, child support"), (3, "56(1)(b), 60(b): included and deducted"),
    (2, "s. 62"), (3, "62(1): moving expenses"), (3, "62(2): students, a residence abroad"), (3, "62(3): what moving expenses are"), (3, "248(1): eligible relocation, the 40 km test"),
    (2, "s. 63"), (3, "63(1): child care expenses"), (3, "63(2): the higher-income spouse"),
    (2, "s. 60.03"), (3, "60.03(1): split-pension amount"), (3, "60(c), 56(1)(a.2): deducted and included"),
    (2, "s. 212"), (3, "212(1)(a), (4): management fees"), (3, "212(1)(b): non-arm's length and participating interest"), (3, "212(2): dividends"), (3, "212.1: surplus stripping by non-residents"), (3, "214(16): thin cap interest as a dividend"), (3, "212(1)(d), 216(1): rent, and the election to file"), (3, "120(1): the 48% for income not earned in a province"),
    (2, "s. 256"), (3, "256(1): associated corporations, (a) to (e)"), (3, "256(1.2)(b)(i): a member's control is the group's"), (3, "256(5.1): de facto control"), (3, "256(2): through a third corporation"),
    (2, "s. 116"), (3, "116(5): 25% without a certificate"), (3, "116(5.3): 50% for depreciable and similar property"),
    (2, "s. 117"), (3, "117(2): the federal rates"),
    (2, "s. 117.1"), (3, "117.1(1), (4): indexing by the CPI"), (3, "117.1(3): rounding"),
    (2, "s. 118"), (3, "118(1.1): basic personal amount"), (3, "118(1)(a): spouse amount"), (3, "118(1)(b): eligible dependant"), (3, "118(1)(b.1), (d), (e): caregiver amounts"), (3, "118(2): age credit"), (3, "118(10): Canada employment credit"), (3, "118(3), (7): pension credit"),
    (2, "s. 118.2"), (3, "118.2(1): the medical expense credit"),
    (2, "s. 118.3"), (3, "118.3(1): the disability credit"), (3, "118.3(2): transfer to a supporting person"),
    (2, "ss. 118.01 to 118.07"), (3, "118.01: adoption"), (3, "118.041: home accessibility"), (3, "118.05: home buyers"), (3, "118.06, 118.07: volunteers"),
    (2, "s. 118.1"), (3, "118.1(1): total gifts"), (3, "118.1(3): the credit"),
    (2, "ss. 118.5, 118.61, 118.81, 118.9"), (3, "118.5(1)(a): tuition"), (3, "118.61: carryforward"), (3, "118.81, 118.9: transfer to a parent"),
    (2, "s. 118.7"), (3, "118.7: CPP and EI credits"),
    (2, "s. 118.62"), (3, "118.62: student loan interest, five-year carryforward"),
    (2, "s. 120.4"), (3, "120.4(1): split income, excluded amounts"), (3, "120.4(2), (3): the tax"),
    (2, "s. 121"), (3, "121: the dividend tax credit"),
    (2, "ss. 127.5 to 127.531"), (3, "127.51: the minimum amount"), (3, "127.52(1): adjusted taxable income"), (3, "127.531: the basic minimum tax credit"), (3, "120.2: recovering minimum tax"),
    (2, "ss. 123 to 125"), (3, "123(1), 124(1): 38%, the abatement"), (3, "123.4(2): general rate reduction"), (3, "125(1): small business deduction"),
    (2, "ss. 123.3, 129"), (3, "123.3: refundable tax on investment income"), (3, "129(1), (4): the dividend refund"),
    (2, "s. 185.1"), (3, "185.1(1): Part III.1 tax on excessive designations"), (3, "185.1(2), (3): the election"),
    (2, "s. 146"), (3, "146(1): the RRSP deduction limit"), (3, "146(5), (5.1): the deduction"),
    (2, "s. 146.3"), (3, "146.3(1), Reg. 7308: the RRIF minimum"),
    (2, "s. 146.01"), (3, "146.01(4): the Home Buyers' Plan repayments"),
    (2, "s. 146.6"), (3, "146.6(1), (5): the FHSA limit and deduction"),
    (2, "s. 180.2"), (3, "180.2(2): OAS recovery tax"),
    (2, "s. 186"), (3, "186(1): Part IV tax"), (3, "186(4): connected corporations"), (3, "186(2): control with non-arm's length persons"),
    (2, "s. 122.5"), (3, "122.5(3): the GST/HST credit"),
    (2, "s. 122.7"), (3, "122.7(2), (3): the Canada workers benefit"),
    (2, "s. 128.1"), (3, "128.1(1)(b), (c): the step-up on arrival"), (3, "128.1(4)(b): deemed disposition on emigration"), (3, "128.1(4)(c): reacquired at value"),
    (2, "s. 248"), (3, "248(1): majority-interest partner"),
    (2, "s. 248"), (3, "taxable Canadian property: the 60-month look-back"),
    (2, "s. 251"), (3, "251(1): arm's length"), (3, "251(2), (3): related persons"), (3, "251(3.1), (3.2): amalgamations"),
    (3, "251(6): blood, marriage, adoption"),
    (2, "s. 251.1"), (3, "251.1(1)(a) to (h): affiliated persons"), (3, "251.1(2): amalgamations"),
    (3, "251.1(3), (4): definitions and rules"),
    (2, "s. 251.2"), (3, "251.2(2)(a): loss restriction event"),
    (2, "s. 256"), (3, "256(7)(a): control not acquired")]
  let mut out := ["mindmap", "  root((Income Tax Act, as encoded))"]
  for ((depth, label), i) in tree.zipIdx do
    out := out ++ [("".pushn ' ' (2 * depth)) ++ s!"n{i}[\"`{label}`\"]"]
  return "\n".intercalate out

def pages : List Page := [
  { file := "flowcharts", title := "Flowcharts of the rules"
    intro := "Each rule written with the `statute` command, drawn from its outline: every condition must be met, and " ++
      "no exception may apply. Grey clauses are facts, orange clauses rest on a judgment call, and blue clauses are " ++
      "other rules. The explanation Lean gives cites a failure on the facts before one that rests on judgment."
    diagrams := [
      ("Section 54, \"superficial loss\"", flowchart SuperficialLoss.superficialLossStatute.outline),
      ("Paragraph 40(2)(g) as a whole", flowchart Paragraph40_2_g.paragraph.outline),
      ("Subparagraph 40(2)(g)(i)", flowchart LossDenial.lossDenialStatute.outline),
      ("Subparagraph 40(2)(g)(ii): debts", flowchart Paragraph40_2_g.debtLoss.outline),
      ("Subparagraph 40(2)(g)(iii): personal-use property", flowchart Paragraph40_2_g.personalUseLoss.outline),
      ("Section 54 \"personal-use property\"", flowchart Paragraph40_2_g.personalUseProperty.outline),
      ("Subsection 40(3.3): suspended losses", flowchart SuspendedLoss.applies.outline),
      ("Subsection 50(2): a personal-use debt that goes bad", flowchart BadDebtPersonalUse.rule.outline),
      ("Subsection 40(3.6): a share disposed of to an affiliated corporation", flowchart ShareToAffiliate.applies.outline),
      ("Paragraph 40(2)(e.1): a debt within a related group", flowchart RelatedDebt.applies.outline),
      ("Section 54 \"principal residence\", for an individual and a year", flowchart PrincipalResidence.principalResidence.outline),
      ("Subsection 73(1): the spousal rollover", flowchart SpousalRollover.rollover.outline),
      ("Subsection 70(6): rollover on death", flowchart Death.rollover.outline),
      ("Subsection 74.5(1): the fair market value exception to attribution", flowchart Attribution.fairMarketValueException.outline),
      ("Subsection 45(1): change in use, with the elections", flowchart ChangeInUse.deemedDisposition.outline),
      ("Subsection 85(1): transfer of property to a corporation", flowchart TransferToCorporation.rollover.outline),
      ("Subsection 84.1(1): shares sold to a non-arm's length corporation", flowchart SurplusStripping.applies.outline),
      ("Section 110.6 \"qualified small business corporation share\"", flowchart CapitalGainsDeduction.qualifiedShare.outline),
      ("Paragraph 251.2(2)(a), with 256(7)(a): loss restriction events", flowchart LossRestrictionEvent.lossRestrictionEvent.outline),
      ("Subsections 74.1(1) and (2): income attribution", flowchart IncomeAttribution.applies.outline),
      ("Subsection 55(2): dividends over safe income", flowchart IntercorporateDividends.subsection55_2.outline),
      ("Paragraph 55(3)(b): butterfly reorganizations", flowchart Butterfly.paragraph55_3_b.outline),
      ("Subsection 86(1): share exchanges", flowchart ShareExchange.applies.outline),
      ("Subsection 44(1): replacement property", flowchart ReplacementProperty.applies.outline),
      ("Subsection 186(4): connected corporations", flowchart Connected.connected.outline),
      ("Subsection 88(1): winding up a subsidiary", flowchart WindingUp.applies.outline),
      ("Subsection 87(1): amalgamation", flowchart Amalgamation87.amalgamation.outline),
      ("Subsection 39(4): the Canadian securities election", flowchart CanadianSecurities.deemedCapital.outline),
      ("Subsection 50(1): bad debts and worthless shares", flowchart BadDebtOrShare.applies.outline),
      ("Subsection 74.4(2): corporate attribution", flowchart CorporateAttribution.applies.outline),
      ("Subsection 15(2): shareholder loans", flowchart ShareholderLoans.included.outline),
      ("Subparagraph 20(1)(c)(i): interest on borrowed money", flowchart InterestDeductibility.deductible.outline),
      ("Subsection 118.3(1): the disability credit", flowchart Disability.eligible.outline),
      ("Subsection 56.1(4): \"support amount\"", flowchart Support.supportAmount.outline),
      ("Subsection 248(1): \"eligible relocation\"", flowchart MovingExpenses.eligible.outline),
      ("Subsection 84(2): distributions on winding-up", flowchart WindingUpDividend.applies.outline),
      ("Subsection 15(1): shareholder benefits", flowchart ShareholderBenefit.applies.outline),
      ("Subsection 44.1(1): \"qualifying disposition\"", flowchart SmallBusinessRollover.qualifying.outline),
      ("Subsection 46(3): sets of personal-use property", flowchart PersonalUse.set.outline),
      ("Subparagraph 40(2)(g)(iv): transfers to registered plans", flowchart Paragraph40_2_g.planTransferLoss.outline),
      ("Clause 40(2)(g)(iv)(A)", flowchart Paragraph40_2_g.planTransferA.outline),
      ("Clause 40(2)(g)(iv)(B)", flowchart Paragraph40_2_g.planTransferB.outline),
      ("Paragraph 251.1(1)(a)", flowchart Affiliation.paragraphA.outline),
      ("Rule X (the placeholder from the design)", flowchart Examples.ruleXStatute.outline)] },
  { file := "decision-trees", title := "Decision trees over the judgment calls"
    intro := "Every way of answering a rule's judgment calls, with the conclusion and its risk at each leaf. A tree " ++
      "whose leaves all agree is a judgment call that doesn't matter."
    diagrams := [
      ("Spouse repurchase: are the shares identical?",
        branchTree SuperficialLoss.rule Transactions.SpouseRepurchase.calls Transactions.SpouseRepurchase.facts),
      ("Sibling and day-31 repurchase: two judgment calls, one answer",
        branchTree SuperficialLoss.rule Transactions.SiblingAndLateRepurchase.calls
          Transactions.SiblingAndLateRepurchase.facts),
      ("TFSA contribution: paragraph 40(2)(g) on both answers to J-AFF",
        branchTree Paragraph40_2_g.paragraph Transactions.TfsaContribution.calls Transactions.TfsaContribution.facts),
      ("A debt sold at a loss: income purpose and arm's length dealing both judged",
        branchTree Paragraph40_2_g.debtLoss debtCalls debtFacts),
      ("Rule X with condition B and the exception both left to judgment",
        branchTree Examples.ruleX ruleXCalls ruleXFacts)] },
  { file := "timelines", title := "Timelines of the superficial loss period"
    intro := "The disposition, the period in paragraph (a) (30 days before to 30 days after, both ends included), every " ++
      "acquisition, and the end of the period in paragraph (b). Acquisitions that meet both (a) and (b) are red."
    diagrams := [
      ("Spouse repurchase", SuperficialLoss.timeline
        (Transactions.SpouseRepurchase.facts Transactions.SpouseRepurchase.position)),
      ("Sibling purchase and day-31 repurchase", SuperficialLoss.timeline (Transactions.SiblingAndLateRepurchase.facts [])),
      ("The edges of the period: days −31, −30, +30 and +31", SuperficialLoss.timeline boundaries),
      ("A suspended loss under 40(3.4): Opco and Sisterco", SuspendedLoss.timeline Transactions.SisterCompanyRepurchase.facts)] },
  { file := "affiliation", title := "Who is affiliated with whom"
    intro := "Worlds of persons under section 251.1, drawn from the computed relation. Rounded boxes are individuals, " ++
      "boxes corporations, hexagons partnerships, cylinders trusts. Dashed arrows are control (orange where a judgment " ++
      "call); each solid line is an affiliated pair, labelled with the paragraph that makes it so. Affiliation is not " ++
      "transitive: Cy's company is affiliated with Cy, but not with Ann."
    diagrams := [
      ("A family group", AffiliatedPersons.diagram familyGroup),
      ("Holdco, owned by the taxpayer and spouse", AffiliatedPersons.diagram Transactions.HoldcoRepurchase.world),
      ("An amalgamation: the hypothetical world of 251.1(2), with Newco supposed to exist immediately before",
        AffiliatedPersons.diagram (Amalgamation.hypothetical parentSubAmalgamation)),
      ("Holdco, owned with a friend, if the taxpayer controls it de facto",
        AffiliatedPersons.diagram (Transactions.HoldcoRepurchase.friendWorld
          [(Transactions.HoldcoRepurchase.friendCalls.head!).assume true]))] },
  { file := "related", title := "Who is related to whom"
    intro := "A family under section 251: children by blood (solid arrows), an adoption in fact (dotted), a marriage " ++
      "(thick line) and control of two companies (dashed). Each thin line is a related pair, labelled with its " ++
      "paragraph. Cousins, and an uncle and his nephew, are not related: blood relationship covers only descendants " ++
      "and brothers and sisters (251(6)(a)). A step-parent is, through marriage (251(6)(b)). Cousinco is related to " ++
      "Uncle, through Cousin (251(2)(b)(iii)), but not to Annco."
    diagrams := [("Three generations", RelatedPersons.diagram threeGenerations)] },
  { file := "series", title := "A transaction series, step by step"
    intro := "The toy three-step plan from `Canteen/Examples/ToySeries.lean`, with Rule X checked after every step. " ++
      "Green states are ones where Rule X applies."
    diagrams := [
      ("If condition B is met (J-B = yes)", seriesGraph [Examples.xOn [(Examples.toyCalls.head!).assume true]]
        Examples.toyPlan Examples.toyStart holding),
      ("If condition B is not met (J-B = no)", seriesGraph [Examples.xOn [(Examples.toyCalls.head!).assume false]]
        Examples.toyPlan Examples.toyStart holding)] } ]

end Canteen.Graphs
