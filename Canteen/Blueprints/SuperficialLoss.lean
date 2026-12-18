import Canteen.Core.Blueprint
import Canteen.ITA.S54.SuperficialLoss
import Canteen.ITA.S40.LossDenial
import Canteen.Lemmas.SuperficialLoss
import Canteen.ITA.S40.LossDenialStatute
import Canteen.ITA.S53.CostAddition
import Canteen.ITA.S251_1.Affiliation
import Canteen.ITA.S251_1.AffiliatedPersons
import Canteen.ITA.S251.RelatedPersons
import Canteen.ITA.S251.Amalgamation
import Canteen.ITA.S3.Income
import Canteen.ITA.S111.NetCapitalLoss
import Canteen.ITA.S40.ShareToAffiliate
import Canteen.ITA.S40.RelatedDebt
import Canteen.ITA.S40.PrincipalResidence
import Canteen.ITA.S69.NonArmsLength
import Canteen.ITA.S73.SpousalRollover
import Canteen.ITA.S70.Death
import Canteen.ITA.S74.Attribution
import Canteen.ITA.S45.ChangeInUse
import Canteen.ITA.S85.TransferToCorporation
import Canteen.ITA.S84_1.SurplusStripping
import Canteen.ITA.S110_6.CapitalGainsDeduction
import Canteen.ITA.S251_2.LossRestrictionEvent
import Canteen.ITA.S74.IncomeAttribution
import Canteen.ITA.S82.Dividends
import Canteen.ITA.S55.IntercorporateDividends
import Canteen.ITA.S13.Depreciable
import Canteen.ITA.S84.Redemption
import Canteen.ITA.S89.CapitalDividendAccount
import Canteen.ITA.S86.ShareExchange
import Canteen.ITA.S44.ReplacementProperty
import Canteen.ITA.S47.IdenticalProperties
import Canteen.ITA.S186.Connected
import Canteen.ITA.S84.ReturnOfCapital
import Canteen.ITA.S88.WindingUp
import Canteen.ITA.S87.Amalgamation
import Canteen.ITA.S51.ConvertibleProperty
import Canteen.ITA.S3.IndividualYear
import Canteen.ITA.S39.CanadianSecurities
import Canteen.ITA.S50.BadDebtOrShare
import Canteen.ITA.S43.PartialDisposition
import Canteen.ITA.S74.CorporateAttribution
import Canteen.ITA.S120_4.SplitIncome
import Canteen.ITA.S117.Rates
import Canteen.ITA.S118.PersonalCredits
import Canteen.ITA.S118_1.Donations
import Canteen.ITA.S123.CorporateRates
import Canteen.ITA.S129.RefundableTax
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
import Canteen.ITA.S55.SafeIncome
import Canteen.ITA.S55.Butterfly
import Canteen.ITA.S3.CorporateYear
import Canteen.ITA.S50.BadDebtPersonalUse
import Canteen.ITA.S40.SuspendedLoss
import Canteen.Lemmas.SuspendedLoss
import Canteen.ITA.S40.Paragraph40_2_g

/-!
# Blueprint: section 54 "superficial loss" and subparagraph 40(2)(g)(i)

Each paragraph of the statute, quoted, linked to the Lean that encodes it; the truths
proven about it; and what is not yet formalized.
-/

namespace Canteen.Blueprints.SuperficialLoss

open Canteen.Blueprint Canteen.ITA Canteen.ITA.SuperficialLoss

def cite (p : String) : String := s!"ITA 54 \"superficial loss\" {p}"

-- The node list has grown past the default elaboration depth.
set_option maxRecDepth 65536 in
def blueprint : Blueprint where
  title := "Section 54 \"superficial loss\", paragraph 40(2)(g), and related provisions"
  summary := [
    "Each paragraph of the definition is quoted from the *Income Tax Act* (consolidation current to " ++
      "2026-10-29; verbatim in `statute/`) and linked to the Lean definition that encodes it. " ++
      "Lean cannot check that an encoding matches the statute; that is what " ++
      "[`docs/review/superficial-loss.md`](../review/superficial-loss.md) is for. " ++
      "Everything built on the encoding is proven."]
  sections := [
    { heading := "The definition, paragraph by paragraph"
      nodes := [
        { id := "P0", kind := .law, title := "Opening words: a loss", citation := "ITA 54 \"superficial loss\"; 40(1)(b)"
          statement := "“superficial loss of a taxpayer means the taxpayer’s loss from the disposition of a particular property where”. " ++
            "The loss is the amount by which the adjusted cost base plus outlays and expenses exceeds the proceeds (paragraph 40(1)(b))."
          lean := [``isLoss, ``lossAmount] },
        { id := "Pa", kind := .law, title := "(a) acquisition in the 61-day period", citation := cite "(a)"
          statement := "“(a) during the period that begins 30 days before and ends 30 days after the disposition, the taxpayer or a " ++
            "person affiliated with the taxpayer acquires a property (in this definition referred to as the “substituted property”) " ++
            "that is, or is identical to, the particular property, and”"
          lean := [``inPeriod, ``Acquirer.isTaxpayerOrAffiliated, ``Acquirer] },
        { id := "Pb", kind := .law, title := "(b) held at the end of the period", citation := cite "(b)"
          statement := "“(b) at the end of that period, the taxpayer or a person affiliated with the taxpayer owns or had a right to " ++
            "acquire the substituted property,”"
          lean := [``paraB] },
        { id := "Pc", kind := .law, title := "(c) listed deemed dispositions", citation := cite "(c)"
          statement := "“except where the disposition was (c) a disposition deemed to have been made by subsection 45(1), section 48 as " ++
            "it read in its application before 1993, section 50 or 70, subsection 104(4), section 128.1, paragraph 132.2(3)(a) or (c), " ++
            "subsection 138(11.3) or 138.2(4) or 142.5(2), section 142.6 or any of subsections 144(4.1) and (4.2) and 149(10),”"
          lean := [``DeemingProvision, ``DeemingProvision.listedInC, ``paraC] },
        { id := "Pd", kind := .law, title := "(d) expiry of an option", citation := cite "(d)"
          statement := "“(d) the expiry of an option,”", lean := [``paraD] },
        { id := "Pe", kind := .law, title := "(e) paragraph 40(2)(e.1) applies", citation := cite "(e)"
          statement := "“(e) a disposition to which paragraph 40(2)(e.1) applies,”", lean := [``paraE] },
        { id := "Pf", kind := .law, title := "(f) loss restriction event", citation := cite "(f)"
          statement := "“(f) a disposition by a taxpayer that was subject to a loss restriction event within 30 days after the disposition,”"
          lean := [``paraF] },
        { id := "Pg", kind := .law, title := "(g) change in exempt status", citation := cite "(g)"
          statement := "“(g) a disposition by a person that, within 30 days after the disposition, became or ceased to be exempt from " ++
            "tax under this Part on its taxable income, or”"
          lean := [``paraG] },
        { id := "Ph", kind := .law, title := "(h) 40(3.4) or 69(5) applies", citation := cite "(h)"
          statement := "“(h) a disposition to which subsection 40(3.4) or 69(5) applies,”", lean := [``paraH] },
        { id := "Pi", kind := .law, title := "(i) rights to acquire are identical", citation := cite "(i)"
          statement := "“and, for the purpose of this definition, (i) a right to acquire a property (other than a right, as security " ++
            "only, derived from a mortgage, hypothec, agreement for sale or similar obligation) is deemed to be a property that is " ++
            "identical to the property, and”"
          lean := [``Identity] },
        { id := "Pj", kind := .law, title := "(j) SIFT wind-up shares before 2013", citation := cite "(j)"
          statement := "“(j) a share of the capital stock of a SIFT wind-up corporation in respect of a SIFT wind-up entity is, if the " ++
            "share was acquired before 2013, deemed to be a property that is identical to equity in the SIFT wind-up entity.”"
          lean := [``acquiredBefore2013] },
        { id := "Pa+", kind := .law, title := "(a) with the deeming rules", citation := cite "(a), (i), (j)"
          statement := "Whether an acquired property “is, or is identical to, the particular property”, with paragraphs (i) " ++
            "and (j) applied, and paragraph (a) as a whole."
          lean := [``isOrIsIdentical, ``paraA], uses := ["Pa", "Pi", "Pj"] },
        { id := "D", kind := .law, title := "The definition as a whole", citation := cite ""
          statement := "A loss is a superficial loss if there is a loss, some acquired property meets both (a) and (b), and none of " ++
            "(c) to (h) applies."
          lean := [``superficialLoss, ``qualifies, ``excepted]
          uses := ["P0", "Pa", "Pb", "Pc", "Pd", "Pe", "Pf", "Pg", "Ph", "Pi", "Pj", "Pa+"] },
        { id := "E", kind := .law, title := "The English explanation agrees", citation := cite ""
          statement := "For every set of facts, the English explanation reaches the same conclusion as the definition. It gives " ++
            "factual reasons before reasons that rest on a judgment call."
          lean := [``explain_sound, ``SuperficialLoss.rule], uses := ["D"] },
        { id := "S", kind := .law, title := "The definition in statute form", citation := cite ""
          statement := "The definition written with the `statute` command, in the Act's own shape: a loss where (a) and (b), " ++
            "except where (c) to (h). Proven to be the same rule as the paragraph-by-paragraph encoding."
          lean := [``superficialLossStatute, ``superficialLossStatute_eq], uses := ["D"] } ] },
    { heading := "Truths proven about the definition"
      text := ["Proven once, for every set of facts, and reusable in any transaction (Layer 2)."]
      nodes := [
        { id := "L1", kind := .law, title := "Restatement", statement :=
            "A loss is superficial exactly when there is a loss, some acquisition meets (a) and (b), and the disposition is not excepted."
          lean := [``superficialLoss_iff], uses := ["D"] },
        { id := "L2", kind := .law, title := "No loss, no superficial loss",
          statement := "Without a loss there is never a superficial loss.", lean := [``not_of_no_loss], uses := ["P0", "D"] },
        { id := "L3", kind := .law, title := "Exceptions always win",
          statement := "If any of (c) to (h) applies, the loss is not superficial, whatever was acquired and however the identity " ++
            "judgment calls are answered."
          lean := [``not_of_excepted], uses := ["Pc", "Pd", "Pe", "Pf", "Pg", "Ph", "D"] },
        { id := "L4", kind := .law, title := "Option expiry",
          statement := "The expiry of an option never gives a superficial loss.", lean := [``not_of_option_expiry], uses := ["L3"] },
        { id := "L5", kind := .law, title := "Death",
          statement := "A disposition deemed by section 70 never gives a superficial loss.", lean := [``not_of_death], uses := ["L3"] },
        { id := "L6", kind := .law, title := "Nothing acquired",
          statement := "If nothing was acquired, there is no superficial loss.", lean := [``not_of_no_acquisitions], uses := ["D"] },
        { id := "L7", kind := .law, title := "Outside the period never matters",
          statement := "An acquisition outside the 61-day period never affects the result.",
          lean := [``outside_period_irrelevant], uses := ["Pa+", "D"] },
        { id := "L8", kind := .law, title := "Not held at the end never matters",
          statement := "An acquisition not held at the end of the period never affects the result, so its identity judgment call " ++
            "makes no difference."
          lean := [``not_held_irrelevant], uses := ["Pb", "D"] },
        { id := "L9", kind := .law, title := "Unaffiliated buyers never matter",
          statement := "An acquisition by a person not affiliated with the taxpayer never affects the result.",
          lean := [``not_affiliated_irrelevant], uses := ["Pa+", "D"] },
        { id := "L10", kind := .law, title := "More acquisitions only add",
          statement := "Adding acquisitions can make a loss superficial, never the reverse.",
          lean := [``mono_acquisitions], uses := ["D"] },
        { id := "L11", kind := .law, title := "Rights to acquire",
          statement := "A right to acquire the particular property, other than a security-only right, counts as identical to it.",
          lean := [``right_to_acquire_identical], uses := ["Pa+"] },
        { id := "L12", kind := .law, title := "SIFT shares from 2013",
          statement := "Paragraph (j) does not apply to a SIFT wind-up share acquired in 2013 or later.",
          lean := [``sift_share_after_2012], uses := ["Pa+"] },
        { id := "L13", kind := .law, title := "When nothing qualifies", statement :=
            "If every acquisition is outside the period, by someone not affiliated with the taxpayer, or not held at the " ++
            "end of the period, the loss is not superficial, however any judgment calls are answered."
          lean := [``not_of_all_fail], uses := ["Pa+", "Pb", "D"] },
        { id := "L14", kind := .law, title := "The 31-day safe harbour", statement :=
            "If every acquisition, by anyone, is more than 30 days after the disposition, the loss is not superficial."
          lean := [``safe_harbour], uses := ["L13"] } ] },
    { heading := "Subparagraph 40(2)(g)(i)"
      nodes := [
        { id := "G0", kind := .law, title := "Opening words: the foreign affiliate carve-out", citation := "ITA 40(2)(g)"
          statement := "Paragraph 40(2)(g) does not reach a property that, for the purposes of computing the exempt, hybrid or " ++
            "taxable surplus or deficit of the taxpayer in respect of another taxpayer of which it is a foreign affiliate, is " ++
            "excluded property (subsection 95(1))."
          lean := [``LossDenial.notCarvedOut, ``LossDenial.openingWords] },
        { id := "G1", kind := .law, title := "The loss is nil", citation := "ITA 40(2)(g)(i)"
          statement := "“a taxpayer’s loss, if any, from the disposition of a property …, to the extent that it is (i) a superficial " ++
            "loss, … is nil”. Built from the definition and the carve-out with `Rule.and`, so its explanation is sound by construction."
          lean := [``LossDenial.rule, ``LossDenial.deniedLoss], uses := ["G0", "E"] },
        { id := "GS", kind := .law, title := "40(2)(g)(i) in statute form", citation := "ITA 40(2)(g)(i)"
          statement := "Subparagraph 40(2)(g)(i) written with the `statute` command, with the statute-form definition as " ++
            "subparagraph (i) and the carve-out as the exception. Proven to be the same rule as `LossDenial.rule`."
          lean := [``LossDenial.lossDenialStatute, ``LossDenial.lossDenialStatute_eq], uses := ["G1", "S"] } ] },
    { heading := "Subparagraphs 40(2)(g)(ii) to (iv), and the paragraph as a whole"
      nodes := [
        { id := "G2", kind := .law, title := "(ii) losses on debts", citation := "ITA 40(2)(g)(ii)"
          statement := "“a loss from the disposition of a debt or other right to receive an amount, unless the debt or right, " ++
            "as the case may be, was acquired by the taxpayer for the purpose of gaining or producing income from a business " ++
            "or property (other than exempt income) or as consideration for the disposition of capital property to a person " ++
            "with whom the taxpayer was dealing at arm’s length,”"
          lean := [``Paragraph40_2_g.debtLoss, ``Paragraph40_2_g.debtLoss_holds], uses := ["P0"] },
        { id := "PUP", kind := .law, title := "Personal-use and listed personal property", citation := "ITA 54"
          statement := "Personal-use property includes (a) property used primarily for the personal use or enjoyment of the " ++
            "taxpayer or related individuals, (b) a debt owing in respect of the disposition of personal-use property, and " ++
            "(c) an option to acquire personal-use property. Listed personal property is personal-use property that is, or " ++
            "is a portion of or an interest in or right to, a work of art, jewellery, a rare folio, manuscript or book, a " ++
            "stamp, or a coin."
          lean := [``Paragraph40_2_g.personalUseProperty, ``Paragraph40_2_g.isListed] },
        { id := "G3", kind := .law, title := "(iii) losses on personal-use property", citation := "ITA 40(2)(g)(iii)"
          statement := "“a loss from the disposition of any personal-use property of the taxpayer (other than listed personal " ++
            "property or a debt referred to in subsection 50(2)),”"
          lean := [``Paragraph40_2_g.personalUseLoss, ``Paragraph40_2_g.personalUseLoss_holds], uses := ["P0", "PUP"] },
        { id := "G4", kind := .law, title := "(iv) transfers to registered plans", citation := "ITA 40(2)(g)(iv)"
          statement := "A loss from the disposition of property to (A) a trust governed by a DPSP, EPSP, FHSA, RDSP, RRIF or " ++
            "TFSA under which the taxpayer is, or immediately after becomes, a beneficiary, or (B) a trust governed by an RRSP " ++
            "under which the taxpayer or the taxpayer's spouse or common-law partner is, or within 60 days after the end of " ++
            "the year becomes, an annuitant."
          lean := [``Paragraph40_2_g.planTransferLoss, ``Paragraph40_2_g.planTransferA, ``Paragraph40_2_g.planTransferB,
            ``Paragraph40_2_g.planTransferLoss_holds], uses := ["P0"] },
        { id := "G5", kind := .law, title := "Paragraph 40(2)(g) as a whole", citation := "ITA 40(2)(g)"
          statement := "The loss is nil if it is within any of subparagraphs (i) to (iv), unless the carve-out in the opening " ++
            "words applies. Proven to deny exactly what subparagraph (i) denies when (ii) to (iv) don't apply."
          lean := [``Paragraph40_2_g.paragraph, ``Paragraph40_2_g.paragraph_holds, ``Paragraph40_2_g.paragraph_eq_lossDenial,
            ``Paragraph40_2_g.paragraph_of_lossDenial, ``Paragraph40_2_g.deniedLoss],
          uses := ["G0", "G1", "E", "G2", "G3", "G4"] } ] },
    { heading := "Related provisions"
      nodes := [
        { id := "R1", kind := .law, title := "Spouses are affiliated", citation := "ITA 251.1(1)(a)"
          statement := "“an individual and a spouse or common-law partner of the individual” are affiliated persons. Used " ++
            "to decide who is \"a person affiliated with the taxpayer\" in paragraphs (a) and (b)."
          lean := [``Affiliation.paragraphA, ``Affiliation.affiliated, ``Affiliation.spouses_affiliated] },
        { id := "R3", kind := .law, title := "Affiliated persons, paragraphs (a) to (h)", citation := "ITA 251.1(1)–(4)"
          statement := "Corporations and their controllers (b), two corporations (c), a corporation and a partnership (d), a " ++
            "partnership and a majority-interest partner (e), two partnerships (f), a person and a trust (g), and two trusts (h), with the " ++
            "definitions in 251.1(3), the rules in 251.1(4), and \"majority-interest partner\" in 248(1). Computed for a " ++
            "whole world of persons as the smallest relation closed under the paragraphs; reflexive and symmetric (proven)."
          lean := [``AffiliatedPersons.rule, ``AffiliatedPersons.affiliated_self, ``AffiliatedPersons.affiliated_symm,
            ``AffiliatedPersons.acquirer_isTaxpayerOrAffiliated], uses := ["R1", "Pa"] },
        { id := "R4", kind := .law, title := "Related persons and arm's length", citation := "ITA 251(1)–(6)"
          statement := "Related persons (251(2), (3), with 251(6) for blood relationship, marriage, common-law partnership " ++
            "and adoption) are deemed not to deal at arm's length (251(1)(a)); otherwise it is a question of fact (c). Used " ++
            "for the arm's length exception in subparagraph 40(2)(g)(ii), and 251(6) also decides who is connected for " ++
            "251.1(4)(d)(iv)."
          lean := [``RelatedPersons.rule, ``RelatedPersons.armsLengthRule, ``RelatedPersons.armsLengthAnswer,
            ``RelatedPersons.not_armsLength_of_related, ``RelatedPersons.related_symm] },
        { id := "R7", kind := .law, title := "Amalgamations", citation := "ITA 251.1(2), 251(3.1), (3.2)"
          statement := "The new corporation and a predecessor are deemed affiliated (251.1(2)) or related (251(3.1)) if they " ++
            "would have been, had the new corporation existed immediately before with the shareholders it had immediately " ++
            "after; and related if the predecessors were each related to each other, otherwise than because of a 251(5)(b) " ++
            "right (251(3.2)). The counterfactual is a hypothetical world given to the affiliation and related-persons rules."
          lean := [``Amalgamation.hypothetical, ``Amalgamation.affiliatedRule, ``Amalgamation.relatedRule,
            ``Amalgamation.related_of_predecessorsRelated], uses := ["R3", "R4"] },
        { id := "R10", kind := .law, title := "Shares to an affiliated corporation; debts within a related group", citation := "ITA 40(3.6), (2)(e.1); 53(1)(f.1), (f.2)"
          statement := "A loss on a share disposed of to the issuing corporation, affiliated immediately after, is nil and spread " ++
            "over the taxpayer's remaining shares of it (40(3.6), 53(1)(f.2)). A loss on an obligation disposed of within a " ++
            "group of three related persons is nil (40(2)(e.1)), and paragraph (e) of the superficial loss definition " ++
            "then excludes it."
          lean := [``ShareToAffiliate.rule, ``ShareToAffiliate.addition_le_loss, ``ShareToAffiliate.not_of_not_affiliated,
            ``RelatedDebt.applies, ``RelatedDebt.denied, ``RelatedDebt.not_superficial, ``RelatedDebt.not_of_unrelated_transferee],
          uses := ["Pe", "D", "R3", "R4"] },
        { id := "R5", kind := .law, title := "A personal-use debt that goes bad", citation := "ITA 50(2)"
          statement := "A debt that is personal-use property, owing by an arm's length person and established to be bad, is " ++
            "deemed disposed of for its cost less the gain on the sale that gave rise to it; so the loss never exceeds that " ++
            "gain. Subparagraph 40(2)(g)(iii) excludes such a debt."
          lean := [``BadDebtPersonalUse.rule, ``BadDebtPersonalUse.deemedProceeds, ``BadDebtPersonalUse.loss_eq_min,
            ``BadDebtPersonalUse.loss_le_gain] },
        { id := "R6", kind := .law, title := "Suspended losses of corporations, trusts and partnerships", citation := "ITA 40(3.3)–(3.5)"
          statement := "The counterpart of the superficial loss rule for corporations, trusts and partnerships: the loss is " ++
            "nil but suspended until the first of the times in 40(3.4)(b). Paragraph (h) of the superficial loss definition " ++
            "defers to it, and it uses that definition's period and exceptions (c) to (g). After a merger, an 88(1) " ++
            "winding-up or a redemption, 40(3.5)(c) and (d) deem the share still owned while the new owner is affiliated."
          lean := [``SuspendedLoss.applies, ``SuspendedLoss.rule, ``SuspendedLoss.releaseDate, ``SuspendedLoss.deemed_owner_no_release,
            ``SuspendedLoss.not_superficial_of_applies, ``SuspendedLoss.not_individual, ``SuspendedLoss.not_of_excepted,
            ``SuspendedLoss.not_of_all_fail, ``SuspendedLoss.safe_harbour],
          uses := ["Pc", "Pd", "Pe", "Pf", "Pg", "Ph", "D", "R3"] },
        { id := "R8", kind := .law, title := "The tax result: capital gains and income", citation := "ITA 3, 38–41"
          statement := "A loss made nil by 40(2)(g) or 40(3.4) is no capital loss (39(1)(b)), so no allowable capital loss " ++
            "(38(b)) reduces the year's taxable capital gains in 3(b). Capital losses reduce only capital gains; an " ++
            "allowable business investment loss reduces any income (3(d)). Amounts are exact, in half-cents."
          lean := [``CapitalGains.ofParagraph40_2_g, ``CapitalGains.ofSuspendedLoss, ``CapitalGains.capitalLoss_of_lossNil,
            ``Income.income, ``Income.capital_losses_only_offset_gains, ``Income.abil_reduces_income],
          uses := ["G5", "R6"] },
        { id := "R9", kind := .law, title := "Net capital losses and taxable income", citation := "ITA 111(8), (1)(b), (1.1); 2(2)"
          statement := "Allowable capital losses that 3(b) cannot use are a net capital loss (111(8)), deductible against " ++
            "taxable capital gains of preceding years and the three following years (111(1)(b)), adjusted for the loss " ++
            "year's inclusion rate (111(1.1)(a)); an individual may also deduct up to $2,000 of pre-1986 losses claimed beyond " ++
            "that against other income (111(1.1)(b)). A loss denied as superficial never becomes one."
          lean := [``NetCapitalLoss.netCapitalLoss, ``NetCapitalLoss.deduction, ``NetCapitalLoss.taxableIncome,
            ``NetCapitalLoss.deduction_le_para3b, ``NetCapitalLoss.not_allowed_far_future, ``NetCapitalLoss.required,
            ``NetCapitalLoss.claimed, ``NetCapitalLoss.pre1986, ``NetCapitalLoss.total, ``NetCapitalLoss.pre1986_le,
            ``NetCapitalLoss.pre1986_le_balance, ``NetCapitalLoss.total_not_individual, ``NetCapitalLoss.total_le],
          uses := ["R8"] },
        { id := "R12", kind := .law, title := "Transfers not at arm's length, and gifts", citation := "ITA 69(1)"
          statement := "A sale below fair market value to a person not at arm's length, a gift, or a transfer to a trust without " ++
            "a change in beneficial ownership is at fair market value for the seller (b); an overpayment to such a person, " ++
            "or a gift received, is at fair market value for the buyer (a), (c). Proven: an undervalue sale is taxed twice."
          lean := [``NonArmsLength.sellerAtFairMarketValue, ``NonArmsLength.buyerAtFairMarketValue,
            ``NonArmsLength.undervalue_sale_double_counted, ``NonArmsLength.gift_at_fair_market_value,
            ``NonArmsLength.sellerDisposition], uses := ["R4", "R8"] },
        { id := "R13", kind := .law, title := "The spousal rollover", citation := "ITA 73(1)-(1.02)"
          statement := "Capital property of an individual transferred to a spouse or common-law partner, a former one in " ++
            "settlement, or a qualifying spousal, alter ego or joint trust, both resident, passes at its adjusted cost base " ++
            "unless the individual elects out; then 69(1) governs. An alter ego or joint trust must be created after 1999 " ++
            "by an individual 65 or older (or take the property with no change in beneficial ownership and no other " ++
            "beneficiary), and an alter ego trust must not elect under 104(4)(a)(ii.1). Proven: no gain, the cost carries " ++
            "over, and the trust conditions."
          lean := [``SpousalRollover.rollover, ``SpousalRollover.proceeds, ``SpousalRollover.transfereeCost,
            ``SpousalRollover.no_gain_on_rollover, ``SpousalRollover.elect_out, ``SpousalRollover.TrustFacts.qualifies,
            ``SpousalRollover.Transferee.in1_01, ``SpousalRollover.spouse_unaffected, ``SpousalRollover.old_trust,
            ``SpousalRollover.elected_out], uses := ["R12"] },
        { id := "R14", kind := .law, title := "Death", citation := "ITA 70(5)(a) to (d), (6), (6.2)"
          statement := "On death, each capital property is deemed disposed of at fair market value (70(5)); property passing " ++
            "to a resident spouse or a qualifying spousal trust, vested within 36 months, rolls over at its adjusted cost " ++
            "base (70(6)), unless the representative elects out (70(6.2)). Depreciable property keeps the deceased's " ++
            "capital cost, the difference deemed allowance already taken (70(5)(c), (6)(e)); proceeds redetermined under " ++
            "13(21.1) set the cost (70(5)(d)); a partnership interest rolled to the spouse is not disposed of (70(6)(d.1)). " ++
            "The deemed disposition is excepted from the superficial loss definition by its paragraph (c)."
          lean := [``Death.rollover, ``Death.proceeds, ``Death.terminalDispositions, ``Death.rollover_no_gain,
            ``Death.to_child_at_fair_market_value, ``Death.slDisposition, ``Death.recipientCapitalCost, ``Death.disposedOf,
            ``Death.capital_cost_kept, ``Death.partnership_not_disposed], uses := ["R8", "Pc"] },
        { id := "R15", kind := .law, title := "Attribution of capital gains to the transferor", citation := "ITA 74.2(1); 74.5(1), (3)"
          statement := "After property is lent or transferred to a spouse or common-law partner, the net taxable capital " ++
            "gains (or allowable capital losses) on the spouse's dispositions of it in the attribution period are the " ++
            "transferor's, and not the spouse's; unless the transfer was for fair market value with the 74.5(1) conditions, " ++
            "or the two are separated and jointly elect."
          lean := [``Attribution.toIndividual, ``Attribution.recipientYear, ``Attribution.fairMarketValueException,
            ``Attribution.net_one_way, ``Attribution.nothing_on_fair_market_value], uses := ["R8", "R13"] },
        { id := "R16", kind := .law, title := "Change in use", citation := "ITA 45(1)–(4)"
          statement := "A change in the use regularly made of a property between gaining or producing income and other " ++
            "purposes is a deemed disposition, at fair market value, of the proportion that changed, and a reacquisition at " ++
            "that amount; unless the taxpayer elects under 45(2) (toward income) or 45(3) (back to a principal residence, " ++
            "with no capital cost allowance claimed: 45(4)). Proven: the gains add up, and the deemed disposition is never " ++
            "a superficial loss (paragraph (c))."
          lean := [``ChangeInUse.deemedDisposition, ``ChangeInUse.proceeds, ``ChangeInUse.costAfter, ``ChangeInUse.elect_45_2,
            ``ChangeInUse.cca_defeats_45_3, ``ChangeInUse.gains_add_up, ``ChangeInUse.not_superficial],
          uses := ["R8", "D"] },
        { id := "R17", kind := .law, title := "Transfer of property to a corporation", citation := "ITA 85(1), (2.1)"
          statement := "Eligible property transferred to a taxable Canadian corporation for consideration including its " ++
            "shares, with a joint election, is disposed of at the elected amount: the amount agreed, but at least the boot " ++
            "and the lesser of cost and value (or, for depreciable property, the least of UCC, cost and value), and at most " ++
            "fair market value; plus any benefit conferred on a related person (e.2). The boot, preferred and common shares " ++
            "take their costs in that order, and the shares' paid-up capital is ground down to the cost less the boot."
          lean := [``TransferToCorporation.rollover, ``TransferToCorporation.electedAmount, ``TransferToCorporation.commonCost,
            ``TransferToCorporation.at_cost_no_gain, ``TransferToCorporation.boot_le_elected,
            ``TransferToCorporation.vehicleRule, ``TransferToCorporation.vehicle_at_ucc, ``TransferToCorporation.pucAddBack,
            ``TransferToCorporation.paidUpCapitalAfter, ``TransferToCorporation.paidUpCapitalAfter_le, ``TransferToCorporation.sharesTCP,
            ``TransferToCorporation.Facts.eligibleProperty, ``TransferToCorporation.derivative_ineligible,
            ``TransferToCorporation.puc_single_class, ``TransferToCorporation.zevRule, ``TransferToCorporation.costFor6_2,
            ``TransferToCorporation.zev_at_cost_amount, ``TransferToCorporation.cashFarmAmount, ``TransferToCorporation.cash_farm,
            ``TransferToCorporation.Facts.realPropertyConditions, ``TransferToCorporation.real_property_control], uses := ["R8"] },
        { id := "R18", kind := .law, title := "Shares sold to a non-arm's length corporation", citation := "ITA 84.1(1), (2); 54 \"proceeds of disposition\" (k)"
          statement := "An individual resident in Canada who disposes of shares to a corporation not at arm's length, connected " ++
            "with the subject corporation after, has the new shares' paid-up capital ground down, and is deemed to receive " ++
            "a dividend for what comes out above the greater of the shares' paid-up capital and their hard adjusted cost base; " ++
            "the dividend is not proceeds. Proven: boot above that amount is a dividend, dollar for dollar."
          lean := [``SurplusStripping.applies, ``SurplusStripping.dividend, ``SurplusStripping.proceeds,
            ``SurplusStripping.boot_over_e_is_dividend, ``SurplusStripping.no_dividend_within_e,
            ``SurplusStripping.ofTransfer], uses := ["R8", "R17"] },
        { id := "R19", kind := .law, title := "The capital gains deduction", citation := "ITA 110.6(1), (1.3), (2), (2.1)"
          statement := "A resident individual who disposes of qualified small business corporation shares (a small business " ++
            "corporation share, held only by related persons for 24 months, in a CCPC with more than half its assets' value " ++
            "in active business assets) may deduct the least of what is left of the lifetime limit, the cumulative gains " ++
            "limit, the annual gains limit, and the 3(b) amount from those shares. Proven: never past the lifetime limit or " ++
            "the annual gains limit, and a cumulative net investment loss never helps."
          lean := [``CapitalGainsDeduction.qualifiedShare, ``CapitalGainsDeduction.deduction,
            ``CapitalGainsDeduction.annualGainsLimit, ``CapitalGainsDeduction.cumulativeGainsLimit,
            ``CapitalGainsDeduction.lifetime_limit, ``CapitalGainsDeduction.deduction_le_annual,
            ``CapitalGainsDeduction.cnil_never_helps, ``CapitalGainsDeduction.qualifiedFarmProperty,
            ``CapitalGainsDeduction.farmFishingDeduction, ``CapitalGainsDeduction.total_le_annual], uses := ["R8"] },
        { id := "R20", kind := .law, title := "Loss restriction events", citation := "ITA 251.2(2)(a); 256(7)(a)"
          statement := "A corporation is subject to a loss restriction event when a person or group acquires control of it " ++
            "(de jure); but not solely because shares are acquired from a related person, by a person related to the " ++
            "corporation, by or from an estate on a death, on a redemption leaving only related persons in control, or by " ++
            "a related group each related to the corporation. The event's date feeds paragraph (f) of the definition."
          lean := [``LossRestrictionEvent.lossRestrictionEvent, ``LossRestrictionEvent.eventDate,
            ``LossRestrictionEvent.related_sale, ``LossRestrictionEvent.no_new_controller, ``LossRestrictionEvent.to_estate],
          uses := ["R4", "Pf"] },
        { id := "R21", kind := .law, title := "Attribution of income to the transferor or lender", citation := "ITA 74.1(1)–(3); 74.5(2), (3)(a)"
          statement := "Income or loss from property transferred or lent to a spouse or common-law partner (in the period of " ++
            "residence and marriage), or to a minor not at arm's length or a niece or nephew (until the year the minor " ++
            "turns 18), is the individual's and not the recipient's; including a share of the income of other property " ++
            "whose debt the property paid down. Not for a transfer at fair market value (74.5(1)), a loan at the " ++
            "prescribed rate with interest paid on time (74.5(2)), or a period of separation (74.5(3)(a))."
          lean := [``IncomeAttribution.applies, ``IncomeAttribution.attributedIncome, ``IncomeAttribution.prescribed_rate_loan,
            ``IncomeAttribution.adult_by_year_end, ``IncomeAttribution.income_split, ``IncomeAttribution.repayment_share_le],
          uses := ["R15"] },
        { id := "R22", kind := .law, title := "Taxable dividends: the gross-up and credit", citation := "ITA 82(1); 121"
          statement := "Taxable dividends from corporations resident in Canada are included in income; an individual adds a " ++
            "gross-up (15% for non-eligible dividends after 2018, 38% for eligible dividends after 2011) and deducts a credit " ++
            "from tax (9/13 and 6/11 of the gross-up). Proven: the credit never exceeds the gross-up."
          lean := [``Dividends.inclusion, ``Dividends.credit, ``Dividends.credit_le_grossUp, ``Dividends.non_eligible_2025] },
        { id := "R23", kind := .law, title := "Intercorporate dividends, and when they are gains", citation := "ITA 112(1); 55(1) \"safe-income determination time\", (2) to (2.5), (3)(a), (3.01), (4), (5)(f)"
          statement := "A corporation deducts taxable dividends from taxable Canadian corporations (112(1)); but the part of a " ++
            "dividend over safe income, paid with a purpose of reducing a capital gain (or a share's value, or increasing " ++
            "cost), is a capital gain or proceeds of disposition instead (55(2)), unless it is a redemption in a series " ++
            "with no unrelated person (55(3)(a), with the (3.01) exemptions and 55(4)) or a butterfly. Unrefunded Part IV tax " ++
            "stays out (55(2)); a stock dividend counts at the greater of its paid-up capital and its value (55(2.2) to (2.4)). " ++
            "Proven: nothing within safe income is caught, never more than the excess, nothing where Part IV tax covers the " ++
            "excess, an exempt event does not count, and what is caught moves from the deduction to proceeds or a gain."
          lean := [``IntercorporateDividends.subsection55_2, ``IntercorporateDividends.caught, ``IntercorporateDividends.deduction,
            ``IntercorporateDividends.within_safe_income, ``IntercorporateDividends.related_redemption,
            ``IntercorporateDividends.conserved, ``IntercorporateDividends.amount55, ``IntercorporateDividends.safeIncomeAfter,
            ``IntercorporateDividends.countedEvents, ``IntercorporateDividends.safeIncomeDeterminationTime,
            ``IntercorporateDividends.caught_le_excess, ``IntercorporateDividends.part_iv_kept,
            ``IntercorporateDividends.exempt_event] },
        { id := "R24", kind := .law, title := "Depreciable property: recapture and terminal losses", citation := "ITA 13(1), (21); 20(16)"
          statement := "A class's undepreciated capital cost is its capital cost (plus earlier recapture) less the capital cost " ++
            "allowance claimed and, for each disposition, the lesser of net proceeds and capital cost. If negative at year " ++
            "end it is recaptured into income; if positive with no property left, it is a terminal loss. Proven: recapture " ++
            "and UCC are never both positive, and recapture never exceeds the allowance claimed."
          lean := [``Depreciable.ClassFacts.ucc, ``Depreciable.ClassFacts.recapture, ``Depreciable.ClassFacts.terminalLoss,
            ``Depreciable.recapture_or_ucc, ``Depreciable.recapture_le_depreciation, ``Depreciable.sold_above_cost],
          uses := ["R8"] },
        { id := "R25", kind := .law, title := "Redemptions of shares", citation := "ITA 84(3), (5)(b), (d), (6) to (9); 54 \"proceeds of disposition\" (j)"
          statement := "A resident corporation that redeems its shares is deemed to pay a dividend of the amount paid over their " ++
            "paid-up capital, shared among the holders by number of shares; the dividend is not proceeds, except to the extent " ++
            "55(2)(b) makes it so. Shares paid count at their paid-up capital increase (84(5)); no dividend where 84(1) " ++
            "applies or on an open-market purchase (84(6)), or for an arm's length individual on prescribed shares (84(8)). " ++
            "Proven: a sole holder's dividend and proceeds add up to the amount paid, the proceeds being the paid-up " ++
            "capital; no dividend on an open-market purchase; and on prescribed shares the proceeds are all that was received."
          lean := [``Redemption.dividend, ``Redemption.proceeds, ``Redemption.sole_holder, ``Redemption.no_dividend_within_puc,
            ``Redemption.corporateDisposition, ``Redemption.amountPaid, ``Redemption.open_market, ``Redemption.prescribed_proceeds],
          uses := ["R8", "R22", "R23"] },
        { id := "R26", kind := .law, title := "The capital dividend account", citation := "ITA 83(2); 89(1) \"capital dividend account\""
          statement := "A private corporation's untaxed half of its capital gains (less the unallowed half of its losses), " ++
            "capital dividends received and life insurance proceeds, less capital dividends paid, can be paid out as capital " ++
            "dividends, which no shareholder includes in income. Proven: a capital dividend never exceeds the account, and " ++
            "one ordinary gain puts exactly its untaxed half in it."
          lean := [``CapitalDividendAccount.account, ``CapitalDividendAccount.capitalDividend,
            ``CapitalDividendAccount.capitalDividend_le_account, ``CapitalDividendAccount.untaxed_half], uses := ["R8"] },
        { id := "R27", kind := .law, title := "Share exchanges in a reorganization of capital", citation := "ITA 86(1)–(4)"
          statement := "All of a taxpayer's shares of a class exchanged in a reorganization of capital for other shares (and " ++
            "boot) are disposed of for the cost of what is received: the boot at its value, the new shares at the old cost less " ++
            "the boot. If the old shares are worth more than what is received and the excess benefits a related person, the " ++
            "proceeds include it and no loss is allowed (86(2)). The new shares' paid-up capital is ground down, and added back " ++
            "as later deemed dividends make up the grind. Proven: an estate freeze has no gain, the paid-up capital never " ++
            "exceeds the increase, and the 86(4) deduction and addition cancel."
          lean := [``ShareExchange.applies, ``ShareExchange.proceeds, ``ShareExchange.newCost, ``ShareExchange.freeze_no_gain,
            ``ShareExchange.benefit_taxed, ``ShareExchange.not_with_85, ``ShareExchange.pucAddBack,
            ``ShareExchange.paidUpCapitalAfter, ``ShareExchange.g1Excess, ``ShareExchange.g1Deduction, ``ShareExchange.afterG1,
            ``ShareExchange.pucReduction_le, ``ShareExchange.paidUpCapitalAfter_le, ``ShareExchange.g1_cancel],
          uses := ["R8", "R17"] },
        { id := "R28", kind := .law, title := "Replacement property", citation := "ITA 44(1), (1.1), (7)"
          statement := "Where property (not a share) is expropriated, destroyed or stolen, or a former business property is " ++
            "sold, and a replacement is acquired within two (or one) taxation years after, the taxpayer may elect to recognize " ++
            "only the proceeds not reinvested; the rest of the gain reduces the replacement's cost; a reserve for proceeds " ++
            "payable later spreads the gain over up to five years (ten for real property to a child, 44(1.1)), but not on a sale to " ++
            "a controlled corporation or majority-owned partnership, or for a non-resident (44(7)). Proven: the " ++
            "gain recognized and deferred add up to the gain otherwise, full reinvestment defers all of it, the reserve is " ++
            "never more than claimed, and none from the fifth year."
          lean := [``ReplacementProperty.applies, ``ReplacementProperty.gain, ``ReplacementProperty.replacementCostAfter,
            ``ReplacementProperty.gain_add_deferred, ``ReplacementProperty.fully_reinvested, ``ReplacementProperty.Reserve.allowed,
            ``ReplacementProperty.Reserve.yearGain, ``ReplacementProperty.reserve_ends, ``ReplacementProperty.reserve_le,
            ``ReplacementProperty.related_no_reserve], uses := ["R8"] },
        { id := "R29", kind := .law, title := "Identical properties: the average cost", citation := "ITA 47(1)-(3)"
          statement := "Identical properties (such as shares of one class) form a pool, each at the average cost; a sale takes " ++
            "its share of the pool's total cost, and additions to cost (such as a 53(1)(f) superficial loss) are averaged in. " ++
            "Debt obligations share the cost by principal amount, and securities from deferred employee options stay out. " ++
            "Proven: the costs of everything sold plus what is left equal everything that went in, to the cent; the " ++
            "53(2)(g.1) deduction and addition cancel; and a deferred option security is not pooled."
          lean := [``IdenticalProperties.run, ``IdenticalProperties.Pool.average, ``IdenticalProperties.conserved,
            ``IdenticalProperties.sell_all, ``IdenticalProperties.Pool.obligationCost, ``IdenticalProperties.g1Share,
            ``IdenticalProperties.afterCD, ``IdenticalProperties.Security.pooled, ``IdenticalProperties.cd_cancel,
            ``IdenticalProperties.obligations_all, ``IdenticalProperties.option_unpooled], uses := ["R8"] },
        { id := "R30", kind := .law, title := "Connected corporations", citation := "ITA 186(2), (4), (7)"
          statement := "A payer corporation is connected with a particular corporation if controlled by it (de jure, or by " ++
            "186(2): more than half the voting shares held by it and persons not at arm's length with it), or if it owns more " ++
            "than 10% of both the voting shares and the value of the payer's shares. Used by 84.1 and the qualified small " ++
            "business corporation share definition."
          lean := [``Connected.connected, ``Connected.controlled186_2, ``Connected.wholly_owned, ``Connected.not_of_ten_percent],
          uses := ["R4"] },
        { id := "R31", kind := .law, title := "Returns of capital, and negative adjusted cost base", citation := "ITA 84(4), (4.1); 53(2)(a)(ii); 40(3); 53(1)(a)"
          statement := "A reduction of paid-up capital paid out by a private corporation is a dividend only to the extent it " ++
            "exceeds the reduction; the rest reduces the shareholder's adjusted cost base, and any excess below nil is a gain " ++
            "(40(3)), added back to bring it to nil. A public corporation's is all dividend unless it distributes recent " ++
            "extraordinary proceeds. Proven: the adjusted cost base never goes below nil."
          lean := [``ReturnOfCapital.dividend, ``ReturnOfCapital.returnOfCapital, ``ReturnOfCapital.deemedGain,
            ``ReturnOfCapital.acb_after, ``ReturnOfCapital.no_dividend_at_puc], uses := ["R8"] },
        { id := "R32", kind := .law, title := "Winding up a subsidiary, and the bump", citation := "ITA 88(1)(a)–(d)"
          statement := "When a 90%-owned taxable Canadian subsidiary is wound up into its parent, its property passes at cost " ++
            "amount; the parent's shares are disposed of for at least their cost; and the excess of that cost over the " ++
            "subsidiary's net tax cost (and dividends received) may be added to the cost of eligible capital property, each up " ++
            "to its value when control was acquired. Proven: no gain to the subsidiary, no loss on the shares, and the bump " ++
            "never exceeds the room."
          lean := [``WindingUp.applies, ``WindingUp.shareProceeds, ``WindingUp.bumpOf, ``WindingUp.bump_le_room,
            ``WindingUp.no_share_loss, ``WindingUp.no_subsidiary_gain], uses := ["R8"] },
        { id := "R33", kind := .law, title := "Amalgamations", citation := "ITA 87(1), (2)(a), (e), (4)"
          statement := "In an amalgamation of taxable Canadian corporations, the new corporation takes the predecessors' " ++
            "capital property at their adjusted cost base (87(2)(e)); a shareholder receiving only new shares disposes of the " ++
            "old shares at their cost and takes the new shares at that cost, unless a benefit is conferred on a related " ++
            "person (87(4)). Proven: the shareholder rolls over with no gain or loss, and a gift portion never makes a loss."
          lean := [``Amalgamation87.amalgamation, ``Amalgamation87.newCorporationCost, ``Amalgamation87.Shareholder.proceeds,
            ``Amalgamation87.shareholder_rollover, ``Amalgamation87.no_loss_on_gift], uses := ["R8", "R17"] },
        { id := "R34", kind := .law, title := "Convertible property", citation := "ITA 51"
          statement := "Shares or convertible debt of a corporation exchanged for its shares, with nothing else received, are " ++
            "not disposed of; the new shares take over the cost. If a benefit is conferred on a related person, the gift " ++
            "portion is taxed and any loss is nil. Not where 85 or 86 applies. The new shares are taxable Canadian property for " ++
            "60 months if the old were, and their paid-up capital is ground to the old shares' (added back as deemed " ++
            "dividends make it up). Proven: a plain conversion is no disposition, the deeming ends after 60 months, the " ++
            "paid-up capital never exceeds the increase, and the 53(2)(g.1) deduction and addition cancel."
          lean := [``ConvertibleProperty.disposition, ``ConvertibleProperty.costTotal, ``ConvertibleProperty.no_disposition,
            ``ConvertibleProperty.not_with_rollover, ``ConvertibleProperty.g1Deduction, ``ConvertibleProperty.afterG1,
            ``ConvertibleProperty.transferFor74_4, ``ConvertibleProperty.deemedTCP, ``ConvertibleProperty.pucReduction,
            ``ConvertibleProperty.pucAddBack, ``ConvertibleProperty.paidUpCapitalOf, ``ConvertibleProperty.g1_cancel,
            ``ConvertibleProperty.tcp_expires, ``ConvertibleProperty.pucReduction_le, ``ConvertibleProperty.paidUpCapitalOf_le,
            ``ConvertibleProperty.debt_no_grind], uses := ["R8", "R17"] },
        { id := "R36", kind := .law, title := "The election for Canadian securities", citation := "ITA 39(4)–(6)"
          statement := "A taxpayer who elects has every Canadian security (shares of resident corporations, mutual fund trust " ++
            "units, and debt of residents) treated as capital property in the election year and after, unless a trader or " ++
            "dealer, financial institution, money-lender or non-resident. The election turns a capital-account judgment call " ++
            "into a fact (proven)."
          lean := [``CanadianSecurities.deemedCapital, ``CanadianSecurities.withElection,
            ``CanadianSecurities.settles_capital_account, ``CanadianSecurities.not_for_non_resident], uses := ["R8"] },
        { id := "R37", kind := .law, title := "Bad debts and worthless shares", citation := "ITA 50(1)"
          statement := "A debt established to have become bad, or a share of a corporation that became bankrupt, was wound up " ++
            "insolvent, or is insolvent and dormant with its dissolution expected, is on election deemed disposed of at year " ++
            "end for nil and reacquired at nil: the whole cost is a capital loss (or business investment loss), never a " ++
            "superficial loss (paragraph (c))."
          lean := [``BadDebtOrShare.applies, ``BadDebtOrShare.disposition, ``BadDebtOrShare.loss_is_cost,
            ``BadDebtOrShare.not_superficial], uses := ["R8", "D"] },
        { id := "R38", kind := .law, title := "Disposing of part of a property", citation := "ITA 43(1)"
          statement := "The cost of a part disposed of is the portion of the whole's adjusted cost base reasonably attributable " ++
            "to it (usually by value, which can be a judgment call); the rest stays with the part kept. Proven: the two add up."
          lean := [``PartialDisposition.partCost, ``PartialDisposition.costs_add_up], uses := ["R8"] },
        { id := "R39", kind := .law, title := "Corporate attribution", citation := "ITA 74.4; 74.5(4), (5)"
          statement := "An individual who transfers or lends property to a corporation, with a main purpose of reducing their " ++
            "income and benefiting a spouse or minor child, niece or nephew who is a specified shareholder, is deemed to " ++
            "receive interest at the prescribed rate on the amount outstanding, less interest received and dividends included " ++
            "on the shares taken back; not while the corporation is a small business corporation. Proven: dividends on the " ++
            "freeze shares at least equal to the prescribed interest leave nothing deemed."
          lean := [``CorporateAttribution.applies, ``CorporateAttribution.deemedInterest, ``CorporateAttribution.dividends_cover,
            ``CorporateAttribution.not_for_small_business, ``CorporateAttribution.Advance.outstanding,
            ``CorporateAttribution.outstandingAmount, ``CorporateAttribution.all_excluded, ``CorporateAttribution.shielded,
            ``CorporateAttribution.living_apart], uses := ["R21", "R22"] },
        { id := "R40", kind := .law, title := "Tax on split income", citation := "ITA 120.4(1)–(3); 20(1)(ww)"
          statement := "A specified individual's private-company dividends and related-business income, other than excluded " ++
            "amounts (by age: inherited property, exempt gains, no related business or an excluded business, a reasonable " ++
            "return, excluded shares), are split income: deducted from income and taxed at the highest rate, less dividend " ++
            "credits. Proven: excluded shares exclude an adult's dividends; a minor has no age-based exclusion."
          lean := [``SplitIncome.splitIncome, ``SplitIncome.excluded, ``SplitIncome.tax, ``SplitIncome.minimumTax,
            ``SplitIncome.excluded_shares, ``SplitIncome.minor_no_reasonable_return], uses := ["R22"] },
        { id := "R41", kind := .law, title := "The federal rates", citation := "ITA 117(2)"
          statement := "An individual's tax is 14% to $57,375, 20.5% to $114,750, 26% to $177,882, 29% to $253,414, and 33% " ++
            "above (2025 amounts, indexed after). Proven: more income never means less tax."
          lean := [``Rates.tax, ``Rates.tax_mono] },
        { id := "R42", kind := .law, title := "The basic personal, spouse, eligible dependant and caregiver amounts",
          citation := "ITA 118(1)(a), (b), (b.1), (c), (d), (e), (1.1)"
          statement := "An individual deducts 14% of the basic personal amount ($12,298 plus an enhancement up to $15,000, " ++
            "phased out between the 117(2)(d) and (e) thresholds), plus, if supporting a spouse, the basic personal amount " ++
            "less the spouse's income, or else, for a single individual supporting a related, wholly dependent person at " ++
            "home, the same less that person's income; plus the infirmity amount for each infirm child, and the caregiver " ++
            "amount for each infirm adult dependant (less income over a threshold, with a top-up where the spouse or " ++
            "dependant is one). Proven: the basic personal amount is always between the base and the enhanced amount, " ++
            "the dependant amount never more than twice it plus the infirmity amount, and the caregiver amount never more " ++
            "than its maximum."
          lean := [``PersonalCredits.basicPersonalAmount, ``PersonalCredits.eligibleDependant, ``PersonalCredits.credit,
            ``PersonalCredits.bpa_between, ``PersonalCredits.full_below, ``PersonalCredits.dependant_le,
            ``PersonalCredits.caregiverAmounts, ``PersonalCredits.caregiver_le], uses := ["R41"] },
        { id := "R43", kind := .law, title := "The charitable donation credit", citation := "ITA 118.1(1) \"total gifts\" (a), (c), (d), (3)"
          statement := "Gifts to qualified donees (of the year and five before) count up to 75% of income plus 25% of the gains " ++
            "on gifted property (all of income in the year of death); the credit is 14% of the first $200, 33% of gifts matched " ++
            "by income in the top bracket, and 29% of the rest; certified cultural and ecological gifts count beyond the " ++
            "income limit. Proven: the charitable gifts counted never exceed income, nor total gifts without cultural or " ++
            "ecological gifts, which count in full."
          lean := [``Donations.totalGifts, ``Donations.credit, ``Donations.totalGifts_le_income, ``Donations.death_year,
            ``Donations.limitedGifts, ``Donations.limitedGifts_le_income, ``Donations.cultural_ecological_uncapped],
          uses := ["R41"] },
        { id := "R44", kind := .law, title := "Corporate rates", citation := "ITA 123(1); 124(1); 123.4(2); 125(1)"
          statement := "A corporation pays 38%, less the 10% provincial abatement, less 13% of its full rate taxable income, less " ++
            "(for a CCPC) 19% of the least of its active business income, taxable income and business limit. Proven: a CCPC's " ++
            "active business income within the limit is taxed at 9%, and a corporation that is not a CCPC pays 15%."
          lean := [``CorporateRates.tax, ``CorporateRates.smallBusinessAmount, ``CorporateRates.fullRateTaxableIncome,
            ``CorporateRates.small_business_rate, ``CorporateRates.general_rate] },
        { id := "R45", kind := .law, title := "Refundable taxes and the dividend refund", citation := "ITA 123.3; 129(1), (4); 186(1)(a) to (d)"
          statement := "A CCPC pays an extra 10⅔% on investment income and Part IV tax of 38⅓% on portfolio dividends; 30⅔% of " ++
            "the investment income and the Part IV tax go into two refundable accounts, refunded at 38⅓% of dividends paid " ++
            "(eligible dividends only from the eligible account); non-capital losses claimed take 38⅓% of themselves off " ++
            "Part IV tax. Proven: the refund never exceeds the accounts, a portfolio dividend paid straight out gets all " ++
            "its Part IV tax back, and losses claimed never raise Part IV tax."
          lean := [``RefundableTax.additionalTax, ``RefundableTax.partIV, ``RefundableTax.lossReduction, ``RefundableTax.nonEligibleAccount,
            ``RefundableTax.dividendRefund, ``RefundableTax.refund_le_accounts, ``RefundableTax.flow_through, ``RefundableTax.partIV_le_gross], uses := ["R44"] },
        { id := "R46", kind := .law, title := "Shareholder loans", citation := "ITA 15(2), (2.6); 80.4(2), (3); 20(1)(j)"
          statement := "A loan from a corporation to a shareholder (or a person connected with one) is income, unless repaid " ++
            "within a year after the corporation's year end, not as part of a series; if it is not income, interest at the " ++
            "prescribed rate (less interest paid) is a benefit; a loan taxed under 15(2) is deducted when repaid. Proven: " ++
            "never both, and a repayment restores what was included."
          lean := [``ShareholderLoans.included, ``ShareholderLoans.inclusion, ``ShareholderLoans.deemedInterest,
            ``ShareholderLoans.not_both, ``ShareholderLoans.repaid_in_time, ``ShareholderLoans.repayment_restores] },
        { id := "R47", kind := .law, title := "The general rate income pool", citation := "ITA 89(1); 185.1(1), (2)"
          statement := "A CCPC's pool grows by 72% of its income taxed at the general rate (taxable income less the small " ++
            "business amount and investment income) and by eligible dividends received, and shrinks by last year's eligible " ++
            "dividends; eligible dividends beyond it are excessive and bear Part III.1 tax of 20% (30%, and the whole dividend, " ++
            "where the pool was artificially increased), unless the excess is elected to be a separate non-eligible dividend. " ++
            "Proven: dividends within the pool are never excessive, and electing the whole excess leaves no Part III.1 tax."
          lean := [``GeneralRateIncomePool.adjustedTaxableIncome, ``GeneralRateIncomePool.pool, ``GeneralRateIncomePool.excessive,
            ``GeneralRateIncomePool.partIII1, ``GeneralRateIncomePool.partIII1After, ``GeneralRateIncomePool.within_pool,
            ``GeneralRateIncomePool.excessive_le, ``GeneralRateIncomePool.full_election],
          uses := ["R44"] },
        { id := "R49", kind := .law, title := "Interest on borrowed money", citation := "ITA 20(1)(c), (d); 20(2) to (2.2), (3)"
          statement := "Interest under a legal obligation on money borrowed and used for the purpose of earning income from a " ++
            "business or property is deductible, apportioned to the part traced to that use and capped at a reasonable " ++
            "amount; not for property with exempt income or life insurance; money borrowed to repay a borrowing takes its " ++
            "use; compound interest paid is deductible too (20(1)(d)); a larger amount promised is the amount borrowed " ++
            "(20(2)); policies under registered plans are not life insurance (20(2.2)). Interest on money borrowed for a 12.2 " ++
            "annuity is deductible, capped at the annuity income once payments begin (20(1)(c)(iv)); 10/8 policy amounts " ++
            "and unverified policy loan interest are not interest (20(2.01), (2.1)). Proven: never more than the interest " ++
            "and compound interest, nil for a personal use, a refinancing inherits the original use, a registered policy " ++
            "is not barred, and the annuity cap."
          lean := [``InterestDeductibility.deductible, ``InterestDeductibility.deduction, ``InterestDeductibility.deduction_le,
            ``InterestDeductibility.personal_nil, ``InterestDeductibility.refinancing_inherits, ``InterestDeductibility.lifeInsurancePolicy,
            ``InterestDeductibility.deemedBorrowed, ``InterestDeductibility.deemedUsed, ``InterestDeductibility.registered_policy,
            ``InterestDeductibility.counted, ``InterestDeductibility.annuityCap, ``InterestDeductibility.annuityCap_le,
            ``InterestDeductibility.apportioned_le, ``InterestDeductibility.annuity_le] },
        { id := "R50", kind := .law, title := "The medical expense credit", citation := "ITA 118.2(1)"
          statement := "14% of medical expenses for the individual, spouse and minor children over the lesser of $2,834 (2025) " ++
            "and 3% of income, plus each other dependant's over the lesser of $2,834 and 3% of the dependant's income; only " ++
            "receipted expenses, paid in a 12-month period ending in the year, not claimed elsewhere. Proven: nothing below " ++
            "the floor."
          lean := [``MedicalExpenses.amount, ``MedicalExpenses.credit, ``MedicalExpenses.reduction_le, ``MedicalExpenses.below_floor] },
        { id := "R51", kind := .law, title := "The disability tax credit", citation := "ITA 118.3(1) to (3)"
          statement := "14% of $10,138 (2025), plus for a minor $5,914 less care expenses over $3,464, for a severe and " ++
            "prolonged impairment markedly restricting a basic activity of daily living, certified and filed, where no " ++
            "attendant or nursing home care for the individual is claimed as a medical expense; what the person cannot use " ++
            "transfers to a supporting relative. Proven: the supplement never exceeds its amount, claiming attendant care " ++
            "rules the credit out, and the person and supporter never use more than the credit between them."
          lean := [``Disability.eligible, ``Disability.amount, ``Disability.credit, ``Disability.supplement_le,
            ``Disability.not_with_attendant_care, ``Disability.transfer, ``Disability.transfer_le, ``Disability.shares,
            ``Disability.shares_le] },
        { id := "R52", kind := .law, title := "Pension income, the age and pension credits, and pension splitting",
          citation := "ITA 118(2), (3), (7), (8); 60.03; 60(c); 56(1)(a.2)"
          statement := "Eligible pension income (pension income at 65, qualified pension income before; never OAS or CPP); the " ++
            "age credit, 14% of $9,028 less 15% of income over $45,522; the pension credit, 14% of up to $2,000; and the " ++
            "joint election to move up to half of eligible pension income to a spouse. Proven: government benefits are " ++
            "never eligible, the split is at most half, and the pension credit at most $280."
          lean := [``PensionSplitting.eligiblePensionIncome, ``PensionSplitting.splitLimit, ``PensionSplitting.ageCredit,
            ``PensionSplitting.pensionCredit, ``PensionSplitting.government_not_eligible, ``PensionSplitting.split_le_half,
            ``PensionSplitting.pension_credit_le] },
        { id := "R53", kind := .law, title := "The OAS recovery tax", citation := "ITA 180.2(1), (2); 60(w)"
          statement := "Part I.2 tax of 15% of adjusted income (income before the 60(w) deduction) over $93,454 (2025), up to " ++
            "the Old Age Security received, and deducted in computing income. Proven: never more than the benefits, and " ++
            "nothing at or below the threshold."
          lean := [``OasRecovery.tax, ``OasRecovery.tax_le_oas, ``OasRecovery.below_threshold] },
        { id := "R54", kind := .law, title := "An increase in paid-up capital", citation := "ITA 84(1); 53(1)(b)"
          statement := "A corporation resident in Canada that increases the paid-up capital of a class, other than by a stock " ++
            "dividend or for net assets, a reduction of other classes or qualifying surplus, is deemed to pay a dividend of " ++
            "the rest, shared by the holders, who add it to their cost. Proven: never more than the increase, nil when paid " ++
            "for in full, and a sole holder's cost rises by the whole dividend."
          lean := [``PaidUpCapitalIncrease.dividendPaid, ``PaidUpCapitalIncrease.dividend, ``PaidUpCapitalIncrease.costAddition,
            ``PaidUpCapitalIncrease.dividendPaid_le, ``PaidUpCapitalIncrease.paid_for, ``PaidUpCapitalIncrease.sole_holder] },
        { id := "R55", kind := .law, title := "The employment, CPP and EI credits", citation := "ITA 118(10); 118.7; 60(e), (e.1)"
          statement := "14% of the lesser of $1,471 (2025) and employment income; 14% of EI premiums and base CPP " ++
            "contributions, each up to its maximum; the enhanced CPP contributions deducted from income. On self-employed " ++
            "earnings, half the base contributions and all the enhanced ones are deducted, and the other half credited. " ++
            "Proven: the employment credit is at most 14% of the indexed amount, nil without employment income, the " ++
            "self-employed base contributions split in half, and the deduction never more than the contributions."
          lean := [``EmploymentCredits.employmentCredit, ``EmploymentCredits.contributionCredit, ``EmploymentCredits.enhancedDeduction,
            ``EmploymentCredits.employmentCredit_le, ``EmploymentCredits.no_employment, ``EmploymentCredits.selfDeduction,
            ``EmploymentCredits.selfCreditBase, ``EmploymentCredits.self_split, ``EmploymentCredits.selfDeduction_le] },
        { id := "R56", kind := .law, title := "Indexing the dollar amounts", citation := "ITA 117.1(1) to (4)"
          statement := "Each specified amount is last year's (unrounded) amount increased by the change in the 12-month " ++
            "average CPI to September 30, rounded to a thousandth, and rounded to the dollar for use. The factors are " ++
            "computed from Statistics Canada's monthly CPI. Proven: every factor from 1999 to 2027 is the one the formula " ++
            "gives from the data; the Act's figures reproduce the 2025 amounts the CRA published; and each year's table row " ++
            "is the computation."
          lean := [``Indexation.computedFactor, ``Indexation.factorTable_correct, ``Indexation.Specified.forYear,
            ``Indexation.published_2025, ``YearAmounts.computed, ``YearAmounts.table_correct] },
        { id := "R57", kind := .law, title := "The adoption, home accessibility, home buyers' and volunteer credits",
          citation := "ITA 118.01(2), (3); 118.041(3); 118.05(3), (4); 118.06(2); 118.07(2)"
          statement := "14% of: adoption expenses less assistance, up to the indexed limit ($19,580 for 2025); home " ++
            "accessibility expenditures up to $20,000; $10,000 in the year a first home is bought; and $6,000 for 200 hours " ++
            "of volunteer firefighting or search and rescue, once. Shared credits take the agreed share. Proven: the " ++
            "adoption amount never exceeds the limit, and the volunteer amount never exceeds $6,000."
          lean := [``SmallCredits.adoptionAmount, ``SmallCredits.accessibilityAmount, ``SmallCredits.homeBuyerAmount,
            ``SmallCredits.volunteerAmount, ``SmallCredits.adoption_le, ``SmallCredits.volunteer_le] },
        { id := "R58", kind := .law, title := "The tuition credit, its carryforward and its transfer",
          citation := "ITA 118.5(1)(a); 118.61; 118.81; 118.9"
          statement := "14% of qualifying tuition fees; unused credits carried forward and used first in later years; up " ++
            "to $700 (14% of $5,000) of the year's credit not needed against the student's own tax transferred, as " ++
            "designated, to a parent or grandparent. Proven: the transfer never exceeds $700, and what is carried in plus " ++
            "the year's credit always equals what is used, transferred and carried out."
          lean := [``Tuition.credit, ``Tuition.carryforwardUsed, ``Tuition.transferred, ``Tuition.unused,
            ``Tuition.transferred_le, ``Tuition.conservation] },
        { id := "R59", kind := .law, title := "Support payments", citation := "ITA 56(1)(b); 56.1(4); 60(b)"
          statement := "A periodic allowance for maintenance, at the recipient's discretion, to a spouse living apart under " ++
            "an order or written agreement (or by a legal parent under a provincial order) is deducted by the payer and " ++
            "included by the recipient, less child support payable since the commencement day and amounts deducted before. " ++
            "The commencement day is the day an order is made after April 1997, or for an older one the earliest later day " ++
            "elected, varied, replaced or specified. Proven: nothing until child support payable is paid, never more than " ++
            "what was paid, a new order commences when made, and an untouched old one never does."
          lean := [``Support.supportAmount, ``Support.amount, ``Support.child_support_first, ``Support.amount_le,
            ``Support.Order.commencementDay, ``Support.childSupportFrom, ``Support.b, ``Support.made_after,
            ``Support.old_untouched] },
        { id := "R60", kind := .law, title := "Child care expenses", citation := "ITA 63"
          statement := "Child care expenses paid for eligible children are deducted, up to $8,000 for each child under 7, " ++
            "$5,000 for older children and $11,000 for a child eligible for the disability credit, and up to two-thirds of " ++
            "earned income; the higher-income supporting person deducts only 1/40 of those amounts a week while the other is " ++
            "a student, incapacitated, in prison or separated. A parent who is a student and has the higher income (or no " ++
            "supporting person) deducts more, by the weeks and months of study. Camps and boarding schools count up to the " ++
            "weekly amount; medical, clothing, transport, education and board do not count. Proven: never more than paid or " ++
            "two-thirds of earned income, nothing for the higher-income spouse while the other is at home, the student " ++
            "deduction never more than what is left, and the camp cap."
          lean := [``ChildCare.Child.annual, ``ChildCare.deduction, ``ChildCare.deduction_le, ``ChildCare.higher_income_nil,
            ``ChildCare.Expense.qualifying, ``ChildCare.paidTotal, ``ChildCare.studentAmount, ``ChildCare.studentDeduction,
            ``ChildCare.total, ``ChildCare.studentDeduction_le, ``ChildCare.total_le, ``ChildCare.camp_le] },
        { id := "R61", kind := .law, title := "Moving expenses", citation := "ITA 62(1)-(3); 248(1) \"eligible relocation\""
          statement := "Moving expenses for a relocation to work (or study full time) in Canada that brings the taxpayer at " ++
            "least 40 km closer to the new work location are deducted, up to the year's income from the new location (or " ++
            "scholarships), the rest in later years, if reimbursements are included in income; a student may also move from or " ++
            "to a residence outside Canada. Moving expenses include travel, moving and storing belongings, 15 days of " ++
            "temporary lodging, breaking the lease or selling the old home, legal fees and transfer taxes on the new home " ++
            "where the old one was sold, up to $5,000 of carrying costs on the vacant old home, and changing documents, " ++
            "but no other cost of buying the new home. Proven: never more than that income or the expenses, what is " ++
            "deducted plus what is carried is what was paid, the student rule only adds, and the 15-day, $5,000 and " ++
            "acquisition limits."
          lean := [``MovingExpenses.eligible, ``MovingExpenses.deduction, ``MovingExpenses.unused, ``MovingExpenses.deduction_le,
            ``MovingExpenses.deducted_plus_unused, ``MovingExpenses.studentEligible, ``MovingExpenses.qualifies,
            ``MovingExpenses.allowed, ``MovingExpenses.allowedUnused, ``MovingExpenses.Costs.total,
            ``MovingExpenses.Costs.lodging, ``MovingExpenses.Costs.purchase, ``MovingExpenses.Costs.carrying,
            ``MovingExpenses.deduction_le_allowed, ``MovingExpenses.worker_allowed, ``MovingExpenses.allowed_le,
            ``MovingExpenses.allowed_plus_unused, ``MovingExpenses.lodging_take, ``MovingExpenses.carrying_le,
            ``MovingExpenses.purchase_unsold, ``MovingExpenses.acquisition_excluded] },
        { id := "R62", kind := .law, title := "The automobile standby charge", citation := "ITA 6(1)(e), (k); 6(2), (2.1); Reg. 7305.1"
          statement := "An employee includes 2% a month of the cost of an employer's car (or 2/3 of the lease cost, less " ++
            "insurance), reduced in proportion to personal kilometres under 1,667 a month where the car must be used and is " ++
            "used primarily for work, less what the employee pays for its use; a car salesperson's employer may use 1½% of " ++
            "an average cost. Personal operating costs the employer pays, not repaid within 45 days after the year, add a " ++
            "benefit of 34 cents a personal kilometre (31 for car salespersons), or half the standby charge on election. " ++
            "Proven: an owned car available all year gives 24% of its cost, repaid operating costs give no benefit, and " ++
            "the election caps it at half the charge."
          lean := [``StandbyCharge.months, ``StandbyCharge.charge, ``StandbyCharge.benefit, ``StandbyCharge.full_year,
            ``StandbyCharge.salespersonRule, ``StandbyCharge.salespersonCost, ``StandbyCharge.rate,
            ``StandbyCharge.operatingApplies, ``StandbyCharge.operatingA, ``StandbyCharge.operatingBenefit,
            ``StandbyCharge.repaid_nil, ``StandbyCharge.half_le] },
        { id := "R63", kind := .law, title := "The stop-loss on shares", citation := "ITA 112(3) to (4.22), (5.5), (5.6), (6.1)"
          statement := "A loss on a share is reduced: for an individual, by the capital dividends received on it, but only " ++
            "down to the loss less the taxable dividends; for a corporation, by the taxable dividends it deducted under " ++
            "section 112, the capital dividends and the life insurance capital dividends; except qualified dividends on a " ++
            "holding of 5% or less owned 365 days. The same for a partner's share of a partnership's loss on a share " ++
            "(112(3.1), with the same small-holding exception (112(3.11)), and for a trust partner by the dividends it designated to " ++
            "corporations, partnerships or trusts); and a loss on a share that is not capital property by all dividends " ++
            "(112(4)). A trust's loss is reduced by its capital dividends (down to the loss less taxable dividends), less " ++
            "an estate's relief for the deceased's gain, plus the dividends it designated to corporations, partnerships or " ++
            "trusts (112(3.2) to (3.32)). Proven: never more than the loss, an individual with no capital dividends keeps it all, the " ++
            "small-holding exception reaches a partner just as it does a holder, an individual's inventory share loss falls by all its dividends, " ++
            "and an estate's relief never increases the reduction. Inventory shares are valued for section 10 with the " ++
            "dividends added back, a trust's inventory share loss falls by its dividends (112(4.2)), small holdings owned " ++
            "a year are left out, and none of it applies to a financial institution's mark-to-market shares. Proven also: " ++
            "the section 10 value is never below the share's value, and the mark-to-market exception."
          lean := [``StopLoss.qualified, ``StopLoss.reduction, ``StopLoss.apply, ``StopLoss.reduction_le,
            ``StopLoss.individual_taxable_only, ``StopLoss.counted4, ``StopLoss.partner_same_exclusion, ``StopLoss.inventory_individual, ``StopLoss.trustReduction,
            ``StopLoss.relief_helps, ``StopLoss.held, ``StopLoss.counted4Raw, ``StopLoss.excluded401, ``StopLoss.inventoryValue,
            ``StopLoss.trustInventory, ``StopLoss.stop_loss_off, ``StopLoss.inventoryValue_ge, ``StopLoss.small_inventory] },
        { id := "R64", kind := .law, title := "A distribution on winding-up", citation := "ITA 84(2), (5)(a), (c), (6)(a); 54 \"proceeds of disposition\" (j)"
          statement := "Funds or property a Canadian corporation distributes to shareholders on the winding-up, discontinuance " ++
            "or reorganization of its business are a dividend to the extent they exceed the paid-up capital reduction; the " ++
            "holders' proceeds exclude it; the corporation's own shares distributed count at their paid-up capital (84(5)), " ++
            "and 84(2) gives way to 84(1) (84(6)(a)). Proven: never more than what was distributed, a sole shareholder's " ++
            "proceeds are the paid-up capital returned, and none where 84(1) applies."
          lean := [``WindingUpDividend.applies, ``WindingUpDividend.dividendPaid, ``WindingUpDividend.proceeds,
            ``WindingUpDividend.dividendPaid_le, ``WindingUpDividend.sole_proceeds, ``WindingUpDividend.distributedAmount,
            ``WindingUpDividend.with_84_1] },
        { id := "R65", kind := .law, title := "Shareholder benefits", citation := "ITA 15(1)"
          statement := "The value of a benefit a corporation confers on a shareholder as shareholder, less what was paid for " ++
            "it and any part section 84 deems a dividend, is income, unless conferred by a return of capital, a redemption, " ++
            "a winding-up, a dividend, a rights offering to all common shareholders and the like. Proven: nothing when paid " ++
            "for in full, and a dividend is never also a 15(1) benefit."
          lean := [``ShareholderBenefit.applies, ``ShareholderBenefit.inclusion, ``ShareholderBenefit.paid_in_full,
            ``ShareholderBenefit.not_dividend] },
        { id := "R66", kind := .law, title := "The small business investment rollover", citation := "ITA 44.1"
          statement := "An individual's gain on eligible small business corporation shares, of an active business corporation " ++
            "throughout and held 185 days, is deferred in the proportion of the proceeds reinvested in replacement shares " ++
            "in the year or the next, whose cost is reduced by the deferral. A holding carries over on a spouse's or " ++
            "parent's death, a relationship breakdown, or a share exchange; the business must be primarily in Canada; " ++
            "professional, financial and real property corporations are excluded; and a series to multiply deferrals " ++
            "gets none. Proven: never more than the gain, all of it when all the proceeds are reinvested, nothing under " ++
            "the anti-avoidance rule or for an excluded corporation, and the 60-month deeming ends."
          lean := [``SmallBusinessRollover.qualifying, ``SmallBusinessRollover.permittedDeferral, ``SmallBusinessRollover.acbReduction,
            ``SmallBusinessRollover.deferral_le, ``SmallBusinessRollover.full_reinvestment, ``SmallBusinessRollover.acquiredAt,
            ``SmallBusinessRollover.deemedActive, ``SmallBusinessRollover.ownedDays, ``SmallBusinessRollover.primarilyInCanada,
            ``SmallBusinessRollover.replacementTCP, ``SmallBusinessRollover.anti_avoidance, ``SmallBusinessRollover.excluded_corp,
            ``SmallBusinessRollover.tcp_expires] },
        { id := "R67", kind := .law, title := "Personal-use property: the $1,000 rule", citation := "ITA 46(1)-(5)"
          statement := "On a disposition of personal-use property, its cost and the proceeds are each at least $1,000 (a part " ++
            "takes its share of the $1,000), and properties ordinarily sold as a set, sold piecemeal to one buyer or group, " ++
            "are one property; not for excluded property given to a charity. A gain or loss on a share or interest is what it " ++
            "would have been but for a fall in value of the entity's personal-use property. Proven: no gain or loss below " ++
            "the floor, the floor never lowers the cost or the proceeds, and such a fall never enlarges a loss or shrinks a gain."
          lean := [``PersonalUse.apply, ``PersonalUse.applyPart, ``PersonalUse.set, ``PersonalUse.applyPiece,
            ``PersonalUse.below_floor, ``PersonalUse.never_lower, ``PersonalUse.withoutDecrease,
            ``PersonalUse.decrease_loss_le, ``PersonalUse.decrease_excess_ge] },
        { id := "R68", kind := .law, title := "Employee stock options", citation := "ITA 7(1)(a), (1.1); 110(1)(d), (d.1); 53(1)(j)"
          statement := "Securities acquired under an employee option are a benefit of their value less what was paid, in the " ++
            "year acquired (or, for an arm's length employee of a CCPC, the year sold); half is deducted if the share is a " ++
            "prescribed, qualified share priced at no less than its value at grant, or (for a CCPC share) kept two years; " ++
            "the benefit is added to the share's cost. Proven: never more than half deducted, and the share costs its value."
          lean := [``StockOptions.benefit, ``StockOptions.inclusionYear, ``StockOptions.deduction, ``StockOptions.adjustedCostBase,
            ``StockOptions.deduction_le, ``StockOptions.cost_is_value] },
        { id := "R69", kind := .law, title := "A corporation's charitable gifts", citation := "ITA 110.1(1)(a), (c), (d), (1.1), (1.2)"
          statement := "A corporation deducts its gifts of the year and the five before, up to the lesser of its income and " ++
            "75% of it plus 25% of the gains on gifts (and recapture on gifted property); the rest carries forward. Proven: " ++
            "never more than income, no more than 75% of it without gains on gifts, and deducted plus carried is what was available."
          lean := [``CorporateDonations.limit, ``CorporateDonations.deduction, ``CorporateDonations.carriedForward,
            ``CorporateDonations.deduction_le_income, ``CorporateDonations.three_quarters, ``CorporateDonations.uncapped,
            ``CorporateDonations.uncapped_le, ``CorporateDonations.charitable_le_income, ``CorporateDonations.afterControl,
            ``CorporateDonations.control_cuts_off, ``CorporateDonations.deducted_plus_carried] },
        { id := "R71", kind := .law, title := "Non-capital losses", citation := "ITA 111(1)(a), (3), (8)"
          statement := "A year's non-capital loss is its losses from business and property, the 112(1) and other listed " ++
            "deductions and (until the eleventh year after) its allowable business investment loss, over its 3(c) amount. " ++
            "It is deducted in the 20 following years or the 3 before, oldest losses first. Proven: a claim takes the " ++
            "lesser of itself and the losses available, a later loss is used only once an earlier one is used up, and a " ++
            "loss of the same year or more than 20 years old cannot be deducted."
          lean := [``NonCapitalLoss.amount, ``NonCapitalLoss.amountAt, ``NonCapitalLoss.queue, ``NonCapitalLoss.deduction,
            ``NonCapitalLoss.remaining, ``NonCapitalLoss.deduction_eq, ``NonCapitalLoss.deduction_le_claim,
            ``NonCapitalLoss.deduction_le_available, ``NonCapitalLoss.earlier_first, ``NonCapitalLoss.not_same_year,
            ``NonCapitalLoss.expired, ``NonCapitalLoss.no_losses] },
        { id := "R72", kind := .law, title := "The business limit", citation := "ITA 125(2), (3), (5)(b), (5.1)"
          statement := "The business limit is $500,000, shared by agreement among associated CCPCs (nil without one, or " ++
            "if the shares exceed 100%, or for a third corporation electing under 256(2)), prorated for a year under 51 weeks, and reduced by the greater of the grind for " ++
            "taxable capital over $10 million and 5 times the group's adjusted aggregate investment income over $50,000. " ++
            "Proven: never more than the shared limit, nil from $150,000 of investment income or $50 million of capital, and " ++
            "no reduction below both thresholds."
          lean := [``BusinessLimit.shared, ``BusinessLimit.prorated, ``BusinessLimit.capitalReduction, ``BusinessLimit.investmentReduction,
            ``BusinessLimit.limit, ``BusinessLimit.shared_le, ``BusinessLimit.limit_le, ``BusinessLimit.investment_grind_full,
            ``BusinessLimit.capital_grind_full, ``BusinessLimit.no_grind] },
        { id := "R73", kind := .law, title := "Associated corporations", citation := "ITA 256(1), (1.1), (1.2), (1.3), (1.4), (1.5), (2), (2.1), (5.1)"
          statement := "Two corporations are associated if one controls the other, the same person or group controls both " ++
            "(a group including any group of shareholders of both whose members control them), or they are controlled by " ++
            "related persons or related groups one of whom owns at least 25% of a class (not a specified class) of the " ++
            "other or of each, counting shares held through corporations, partnerships and trusts, rights to acquire " ++
            "shares (and to have others' redeemed), and a minor child's shares; or if kept separate mainly to reduce tax. De facto " ++
            "control counts. Two corporations each associated with a third are associated (for " ++
            "section 125, only through a CCPC that has not elected; an electing third has no business limit). Proven: a corporation that controls another is associated with it, " ++
            "two corporations with the same controller are associated, and uncontrolled corporations are not (but for 256(2.1))."
          lean := [``Associated.paraA, ``Associated.paraB, ``Associated.paraC, ``Associated.paraD, ``Associated.paraE,
            ``Associated.associated, ``Associated.associatedWithAny, ``Associated.controls_other, ``Associated.same_controller,
            ``Associated.uncontrolled, ``Associated.shareOf, ``Associated.classBp, ``Associated.ownedBp, ``Associated.minorsOf, ``Associated.Group.associatedWith, ``Associated.Group.electedNil,
            ``Associated.Group.direct_associated],
          uses := ["R4"] },
        { id := "R74", kind := .law, title := "Meals and entertainment", citation := "ITA 67.1"
          statement := "An amount for food, beverages or entertainment is deemed to be 50% of the lesser of what was paid " ++
            "and a reasonable amount (a long-haul truck driver's road meals, 80%), except where the business sells them, " ++
            "for a charity fundraiser, when billed to a client, as a taxable benefit, at a remote site or camp, or for up " ++
            "to six staff events a year; a conference fee that does not identify its food part includes $50 of food a day. " ++
            "Proven: never more than was paid, half without an exception, and a seventh staff event loses the exception."
          lean := [``MealsEntertainment.specifiedPercentage, ``MealsEntertainment.Expense.deemed, ``MealsEntertainment.Conference.deemed,
            ``MealsEntertainment.deductible, ``MealsEntertainment.Expense.deemed_le, ``MealsEntertainment.Expense.half,
            ``MealsEntertainment.Expense.seventh_event] },
        { id := "R75", kind := .law, title := "Financing expenses", citation := "ITA 20(1)(e), (e.1), (f)"
          statement := "The costs of issuing shares or of borrowing for a business or property are deducted at 20% a year " ++
            "(prorated for a short year), up to what is left; when the debt is repaid at arm's length, the rest. Annual " ++
            "standby and similar fees are deducted in their year. Principal, interest and profit-based amounts are " ++
            "excluded. A partnership that ceases passes what is left to its members by value. A discount on the taxpayer's " ++
            "own debt is deducted as the principal is paid: in full if issued at 97% or more at a yield within 4/3 of the " ++
            "stipulated interest, otherwise half. Proven: never more than what is left, a fifth in a full year, a discount " ++
            "deduction never more than what was paid or the discount, and a member's share never more than the whole."
          lean := [``FinancingExpenses.Expense.deduction, ``FinancingExpenses.Expense.schedule, ``FinancingExpenses.Fee.deduction,
            ``FinancingExpenses.deduction, ``FinancingExpenses.Expense.deduction_le_remaining, ``FinancingExpenses.Expense.full_year,
            ``FinancingExpenses.Obligation.shallow, ``FinancingExpenses.Obligation.discountPaid,
            ``FinancingExpenses.Obligation.deduction, ``FinancingExpenses.expenseDeduction, ``FinancingExpenses.memberShare,
            ``FinancingExpenses.Obligation.deduction_le_paid, ``FinancingExpenses.Obligation.deduction_le_discount,
            ``FinancingExpenses.ceased_nil, ``FinancingExpenses.memberShare_le] },
        { id := "R76", kind := .law, title := "Work space in the home", citation := "ITA 18(12); 8(13)"
          statement := "A home work space is deductible only if it is the principal place of business (or where an employee " ++
            "principally works), or used exclusively and regularly for meeting clients; then at most the income from the " ++
            "business or employment, the rest carried forward. Proven: it never creates a loss, nothing is lost while the " ++
            "space qualifies, and an unqualified space gives nothing."
          lean := [``WorkSpace.eligible, ``WorkSpace.deduction, ``WorkSpace.carriedForward, ``WorkSpace.deduction_le_income,
            ``WorkSpace.nothing_lost, ``WorkSpace.not_eligible] },
        { id := "R77", kind := .law, title := "Doubtful and bad debts", citation := "ITA 12(1)(d), (i); 20(1)(l)(i), (p)(i)"
          statement := "A business deducts a reasonable reserve for doubtful debts it has included in income, and adds it " ++
            "back the next year; debts established to be bad are deducted, and amounts later recovered on them included. " ++
            "Proven: a reserve never exceeds the debt, no debt is both reserved and written off, a debt never included in " ++
            "income gives neither, and the reserve reverses the next year."
          lean := [``DoubtfulDebts.reserve, ``DoubtfulDebts.badDebts, ``DoubtfulDebts.inclusions, ``DoubtfulDebts.net,
            ``DoubtfulDebts.Receivable.reserve_le, ``DoubtfulDebts.Receivable.not_both, ``DoubtfulDebts.Receivable.not_included,
            ``DoubtfulDebts.reverses] },
        { id := "R78", kind := .law, title := "Amounts received in advance", citation := "ITA 12(1)(a), (e)(i); 20(1)(m)"
          statement := "Amounts received for goods or services not yet delivered are income when received, less a " ++
            "reasonable reserve for what remains after the year, which comes back into income the next year. Proven: the " ++
            "reserve never exceeds the advances, and over the two years an advance is income exactly once."
          lean := [``AdvancePayments.included, ``AdvancePayments.reserve, ``AdvancePayments.net, ``AdvancePayments.Advance.reserve_le,
            ``AdvancePayments.reserve_le, ``AdvancePayments.two_years] },
        { id := "R79", kind := .law, title := "The reserve for unpaid amounts on property sold", citation := "ITA 20(1)(n); 20(8); 12(1)(e)(ii)"
          statement := "When property sold in the course of a business is paid for over two years or more, a reasonable " ++
            "reserve for the profit in the unpaid part is deducted, and added back the next year; never for a sale more " ++
            "than 36 months before the year end, to a related corporation or partnership, or by an exempt or non-resident " ++
            "taxpayer. Proven: never more than the profit, and none after 36 months."
          lean := [``InstalmentSales.Sale.longTerm, ``InstalmentSales.Sale.tooOld, ``InstalmentSales.Sale.reserve, ``InstalmentSales.reserve,
            ``InstalmentSales.net, ``InstalmentSales.Sale.reserve_le_profit, ``InstalmentSales.Sale.none_after_three_years] },
        { id := "R80", kind := .law, title := "Prepaid expenses", citation := "ITA 18(9)(a), (b)"
          statement := "An amount paid for services, interest, taxes, rent, royalties or insurance for a period after the " ++
            "year is deducted day by day in the years it relates to (prepaid interest of a corporation, partnership or " ++
            "trust excepted). Proven: no year's share exceeds the amount, and a period within the year is deducted in full."
          lean := [``PrepaidExpenses.Outlay.share, ``PrepaidExpenses.Outlay.upTo, ``PrepaidExpenses.Outlay.deduction,
            ``PrepaidExpenses.deduction, ``PrepaidExpenses.Outlay.share_le, ``PrepaidExpenses.Outlay.within] },
        { id := "R81", kind := .law, title := "Thin capitalization", citation := "ITA 18(4); 18(5) \"equity amount\"; 212(2); 214(16)(a), (17)(a)"
          statement := "A Canadian corporation cannot deduct the part of its interest on debts to specified non-residents " ++
            "that corresponds to the average debt over 1.5 times its equity (retained earnings at the start of the year, " ++
            "and the average contributed surplus and paid-up capital from specified non-resident shareholders); the " ++
            "interest denied is a dividend to the non-resident, for Part XIII withholding. Proven: never more than the " ++
            "interest, nothing within the 1.5 to 1 ratio, and a treaty rate under 25% withholds less."
          lean := [``ThinCapitalization.averageDebt, ``ThinCapitalization.equityAmount, ``ThinCapitalization.excessDebt,
            ``ThinCapitalization.denied, ``ThinCapitalization.deemedDividend, ``ThinCapitalization.partXIII,
            ``ThinCapitalization.denied_le, ``ThinCapitalization.within_ratio, ``ThinCapitalization.treaty_le] },
        { id := "R82", kind := .law, title := "Part XIII tax on management fees, interest and dividends", citation := "ITA 212(1)(a), (b), (2), (3), (4)"
          statement := "A non-resident pays 25% (or a lower treaty rate) on dividends from a Canadian corporation, and on " ++
            "interest that is paid to a non-arm's length person and not fully exempt, or is participating debt interest, " ++
            "and on management fees other than reasonable amounts for arm's length services in the ordinary course of the " ++
            "non-resident's business or reimbursing specific expenses. Proven: never more than 25%, arm's length interest " ++
            "that is not participating bears none, and neither does a reasonable ordinary-course fee."
          lean := [``Withholding.Payment.taxable, ``Withholding.Payment.rate, ``Withholding.Payment.tax, ``Withholding.tax,
            ``Withholding.Payment.excluded, ``Withholding.Payment.base,
            ``Withholding.Payment.base_le, ``Withholding.Payment.tax_le, ``Withholding.arms_length_interest, ``Withholding.ordinary_course_fee] },
        { id := "R83", kind := .law, title := "A non-resident's rent: Part XIII or the 216 election", citation := "ITA 212(1)(d); 216(1); 120(1); 118.94"
          statement := "A non-resident individual's rent from Canadian real property bears 25% of the gross under Part XIII, " ++
            "or, on electing, Part I tax on the net income at the year's rates, plus 48% for income not earned in a " ++
            "province, without personal credits unless substantially all income is earned in Canada. Proven: no net " ++
            "income, no tax on electing."
          lean := [``RentalElection.partXIII, ``RentalElection.credits, ``RentalElection.basicTax, ``RentalElection.surtax,
            ``RentalElection.electedTax, ``RentalElection.saving, ``RentalElection.no_net_income],
          uses := ["R41", "R56"] },
        { id := "R85", kind := .law, title := "Taxable Canadian property", citation := "ITA 248(1) \"taxable Canadian property\" (a) to (f)"
          statement := "Canadian real property and Canadian business property are taxable Canadian property; so is an " ++
            "unlisted share or a partnership or trust interest that drew more than half its value from Canadian real, " ++
            "resource or timber property at any time in the last 60 months, and a listed share if at the same time the " ++
            "taxpayer's non-arm's length group also held 25% of the class; and options on any of them. Proven: an unlisted " ++
            "share at 50% or less throughout is not, a listed share held under 25% throughout is not, and an option follows " ++
            "what it is over."
          lean := [``TaxableCanadianProperty.Property.isTCP, ``TaxableCanadianProperty.unlisted_below_half,
            ``TaxableCanadianProperty.listed_small_holding, ``TaxableCanadianProperty.option_iff] },
        { id := "R84", kind := .law, title := "Buying from a non-resident", citation := "ITA 116(5), (5.01), (5.3)"
          statement := "A purchaser of taxable Canadian property from a non-resident must remit 25% of the cost over any " ++
            "certificate limit (50% for depreciable, resource and similar property), unless it had no reason after " ++
            "reasonable inquiry to think the vendor non-resident, the property is treaty-protected with notice given, or a " ++
            "116(4) certificate was issued. Proven: never more than half the cost, and nothing when the certificate covers it."
          lean := [``Purchaser.Purchase.rate, ``Purchaser.Purchase.notTCP, ``Purchaser.Purchase.excepted, ``Purchaser.Purchase.liability,
            ``Purchaser.Purchase.liability_le, ``Purchaser.Purchase.full_certificate], uses := ["R85"] },
        { id := "R86", kind := .law, title := "Becoming and ceasing to be resident", citation := "ITA 128.1(1)(b), (c); 128.1(4)(b), (c)"
          statement := "An individual who leaves Canada is deemed to have sold each property at its value and bought it back, " ++
            "except Canadian real and resource property, property of a business in Canada, excluded rights such as " ++
            "pensions and RRSPs, property brought to Canada by a short-term resident, and property elected on returning; " ++
            "the gains and losses are capital gains and losses of the year. An individual who arrives takes each property " ++
            "(other than taxable Canadian property, Canadian business property and excluded rights) at its value. Proven: " ++
            "excepted property keeps its cost, property deemed disposed of costs its value, Canadian real property is never " ++
            "deemed disposed of on leaving, and on arriving foreign property is stepped up while taxable Canadian property is not."
          lean := [``Emigration.Holding.deemed, ``Emigration.dispositions, ``Emigration.Holding.costAfter, ``Emigration.netTaxableGains,
            ``Emigration.Holding.excepted_keeps_cost, ``Emigration.Holding.deemed_cost, ``Emigration.Holding.real_property,
            ``Emigration.Arriving.deemed, ``Emigration.Arriving.costOnArrival, ``Emigration.Arriving.step_up, ``Emigration.Arriving.tcp_keeps_cost],
          uses := ["R8", "R85"] },
        { id := "R88", kind := .law, title := "Reversionary trusts", citation := "ITA 75(2), (3)"
          statement := "Where a resident trust holds property that may revert to the person who contributed it, pass as that " ++
            "person later decides, or not be sold without that person's consent, the income, losses and taxable gains " ++
            "from it are that person's while alive and resident, unless the trust is a registered plan or another 75(3) " ++
            "trust. Proven: each amount is either the contributor's or the trust's, and an excluded trust is never caught."
          lean := [``ReversionaryTrust.applies, ``ReversionaryTrust.toContributor, ``ReversionaryTrust.toTrust,
            ``ReversionaryTrust.split, ``ReversionaryTrust.excluded_trust] },
        { id := "R89", kind := .law, title := "Distributions of trust property", citation := "ITA 107(2), (2.1), (4.1)"
          statement := "A personal trust that distributes property to a beneficiary for a capital interest does so at its " ++
            "cost, the beneficiary taking that cost (bumped for a capital interest bought for more than its cost amount); " ++
            "but where 75(2) applied to the trust's property and the beneficiary is not the contributor or the " ++
            "contributor's spouse, the distribution is at value. Proven: no gain on a rollover, value both ways when " ++
            "107(4.1) applies, and a distribution back to the contributor is never caught."
          lean := [``TrustDistribution.Distribution.tainted, ``TrustDistribution.Distribution.rollover, ``TrustDistribution.Distribution.trustGain,
            ``TrustDistribution.Distribution.beneficiaryCost, ``TrustDistribution.Distribution.interestProceeds,
            ``TrustDistribution.Distribution.no_gain_on_rollover, ``TrustDistribution.Distribution.tainted_at_value,
            ``TrustDistribution.Distribution.to_contributor],
          uses := ["R88"] },
        { id := "R90", kind := .law, title := "The 21-year rule", citation := "ITA 104(4)(a) to (c)"
          statement := "A trust is deemed to sell its capital property (other than depreciable property) and land inventory at " ++
            "value, and buy it back, on its 21st anniversary and every 21 years after; a spousal, alter ego or joint trust " ++
            "on the life beneficiary's death and every 21 years after. Proven: an ordinary trust's first day is 21 years " ++
            "after its creation, there is no day before the first, and a spousal trust has none while the spouse lives."
          lean := [``TwentyOneYear.firstDay, ``TwentyOneYear.dayIn, ``TwentyOneYear.dispositions, ``TwentyOneYear.netTaxableGains,
            ``TwentyOneYear.ordinary_first, ``TwentyOneYear.none_before, ``TwentyOneYear.life_interest_alive],
          uses := ["R8"] },
        { id := "R91", kind := .law, title := "A trust's income paid to beneficiaries, and its tax", citation := "ITA 104(6)(b), (13)(a), (19), (21), (24); 122(1)(a), (1.1); 82(1); 121; 118.1(3); 120.2(1)"
          statement := "A trust deducts the income that became payable to beneficiaries (paid, or enforceable, in the year), " ++
            "and they include it; dividends and capital gains designated for a beneficiary keep their character, within " ++
            "the trust's totals and each beneficiary's share. What the trust keeps is taxed at 33%, or at the graduated " ++
            "rates for a graduated rate estate or qualified disability trust, with the gross-up and dividend tax credit on " ++
            "the dividends it keeps, the donation credit (every dollar over $200 at 33% for a flat-rate trust) and the recovery of earlier minimum tax. Proven: the deduction never exceeds the trust's " ++
            "income, the dividends designated never exceed what the trust received, and a trust that pays it all out pays no tax."
          lean := [``TrustIncome.income, ``TrustIncome.deduction, ``TrustIncome.retained, ``TrustIncome.dividendsTo,
            ``TrustIncome.gainsTo, ``TrustIncome.shares, ``TrustIncome.keptDividends, ``TrustIncome.grossUp, ``TrustIncome.amountTaxable,
            ``TrustIncome.donationCredit, ``TrustIncome.minimumTaxRecovery, ``TrustIncome.tax, ``TrustIncome.deduction_le_income,
            ``TrustIncome.allowDividends_le, ``TrustIncome.all_out], uses := ["R22", "R41", "R43", "R56"] },
        { id := "R92", kind := .law, title := "The Home Buyers' Plan", citation := "ITA 146.01(1), (3) to (6)"
          statement := "A first-time buyer may withdraw up to $60,000 a year from an RRSP for a home, starting from a nil " ++
            "balance, and repays it over 15 years: each year's requirement is the balance over the years left, and what " ++
            "is not repaid is income; the balance is income on emigration (less what is repaid within 60 days) or death. Proven: repaying what is required includes nothing, and in the fifteenth year the " ++
            "whole balance is required."
          lean := [``HomeBuyersPlan.withinLimit, ``HomeBuyersPlan.required, ``HomeBuyersPlan.inclusion, ``HomeBuyersPlan.schedule,
            ``HomeBuyersPlan.onEmigration, ``HomeBuyersPlan.onDeath, ``HomeBuyersPlan.repaid, ``HomeBuyersPlan.last_year] },
        { id := "R93", kind := .law, title := "The First Home Savings Account deduction", citation := "ITA 146.6(1), (5)"
          statement := "Each year's FHSA limit is the lesser of the year's contributions (with last year's excess) and " ++
            "$8,000 plus up to $8,000 of unused room carried forward; contributions within the limits are deducted, when " ++
            "the holder chooses, up to $40,000 in all. Proven: a year's limit is at most $16,000, and the deductions in all " ++
            "at most $40,000."
          lean := [``FirstHomeSavings.carryforward, ``FirstHomeSavings.available, ``FirstHomeSavings.step, ``FirstHomeSavings.limits,
            ``FirstHomeSavings.deductions, ``FirstHomeSavings.carryforward_le, ``FirstHomeSavings.limit_le, ``FirstHomeSavings.deducted_le] },
        { id := "R95", kind := .law, title := "The RRIF minimum amount", citation := "ITA 146.3(1) \"minimum amount\"; ITR 7308(3), (4)"
          statement := "A RRIF must pay out at least its value at the start of the year times a factor: 1/(90 - age) before " ++
            "71, then the Regulation 7308 table, from 5.28% at 71 to 20% at 95 and after; nothing in the year it is set up. " ++
            "Proven: never more than a fifth of the fund."
          lean := [``RRIFMinimum.tableFactor, ``RRIFMinimum.minimum, ``RRIFMinimum.tableFactor_le, ``RRIFMinimum.minimum_le] },
        { id := "R96", kind := .law, title := "Capital cost allowance", citation := "ITR 1100(1)(a), (2)"
          statement := "The most a taxpayer may claim for a class is its rate of the undepreciated capital cost, adjusted by " ++
            "the half-year rule (half the year's net additions off) and, for accelerated investment incentive property of " ++
            "the general classes available before 2024, half of it added (after 2023, neither). Proven: the half-year rule " ++
            "halves a new addition's claim, and the claim never exceeds the adjusted UCC."
          lean := [``CapitalCostAllowance.rate, ``CapitalCostAllowance.ClassYear.a, ``CapitalCostAllowance.ClassYear.adjusted, ``CapitalCostAllowance.ClassYear.maximum,
            ``CapitalCostAllowance.ClassYear.closing, ``CapitalCostAllowance.half_year, ``CapitalCostAllowance.maximum_le,
            ``CapitalCostAllowance.short_le] },
        { id := "R97", kind := .law, title := "Passenger vehicle limits", citation := "ITA 13(7)(g), (i); 67.2; 67.3; ITR 7307"
          statement := "A passenger vehicle's capital cost is capped at the prescribed amount for its year ($38,000 after 2024, " ++
            "$61,000 for a zero-emission vehicle, each plus sales taxes); interest on the loan at $300 or $350 per 30 days; " ++
            "lease charges at the lesser of the monthly limit and the charges scaled by the cost limit over 85% of the list " ++
            "price. Proven: never more than the cost or the charges, and a vehicle under the limit keeps its cost."
          lean := [``PassengerVehicles.costA, ``PassengerVehicles.capitalCost, ``PassengerVehicles.interest, ``PassengerVehicles.Lease.paraC,
            ``PassengerVehicles.Lease.paraD, ``PassengerVehicles.Lease.deductible, ``PassengerVehicles.capitalCost_le,
            ``PassengerVehicles.Lease.deductible_le, ``PassengerVehicles.under_limit] },
        { id := "R98", kind := .law, title := "The prescribed rate of interest", citation := "ITR 4301"
          statement := "The prescribed rate for a quarter is the mean of the three-month Treasury Bill auction yields in the " ++
            "first month of the quarter before, rounded up to a whole percent; 4% more on amounts owed to the Receiver " ++
            "General, and 2% more (nil for a corporation) on refunds. Proven: the rate is always a whole percent, and the " ++
            "rate on amounts owed is always 4% above it."
          lean := [``PrescribedRate.base, ``PrescribedRate.general, ``PrescribedRate.owing, ``PrescribedRate.refund,
            ``PrescribedRate.whole, ``PrescribedRate.owing_spread] },
        { id := "R99", kind := .law, title := "The Canada workers benefit", citation := "ITA 122.7(2), (3); 117.1(1)(q), (r)"
          statement := "A low-income worker is credited 27% of working income over $3,000, up to a maximum ($1,633 single, " ++
            "$2,813 family in 2025), less 15% of adjusted net income over a threshold; with the disability credit, a " ++
            "supplement too. The Act's 2021 amounts are indexed from the CPI. Proven: never more than the maximum, and " ++
            "nothing without working income over $3,000."
          lean := [``WorkersBenefit.amount, ``WorkersBenefit.paraA, ``WorkersBenefit.paraB, ``WorkersBenefit.benefit,
            ``WorkersBenefit.supplement, ``WorkersBenefit.benefit_le_max, ``WorkersBenefit.low_working_income],
          uses := ["R56"] },
        { id := "R100", kind := .law, title := "The GST/HST credit", citation := "ITA 122.5(3), (4); 117.1(1)(m)"
          statement := "A lower-income individual is paid, quarterly from July of the next year, a credit for the individual, " ++
            "a spouse and each dependant (with a single supplement phased in over a low income), less 5% of the family's " ++
            "adjusted income over a threshold; the amounts are indexed. Proven: never more than A."
          lean := [``GstCredit.amount, ``GstCredit.paraA, ``GstCredit.paraB, ``GstCredit.annual, ``GstCredit.quarterly,
            ``GstCredit.annual_le],
          uses := ["R56"] },
        { id := "R101", kind := .law, title := "Partnerships, the at-risk rules and a limited partner's negative cost", citation := "ITA 96(1), (2.1), (2.2); 111(1)(e); 53(1)(e); 53(2)(c); 40(3.1), (3.11), (3.12), (3.2); 98(1); 98.1(1)(c)"
          statement := "A partner includes its share of each of the partnership's incomes, losses and capital gains and losses; " ++
            "the interest's cost goes up by income (with whole capital gains) and contributions and down by losses and " ++
            "drawings (the period's own income and losses only after its end); a limited partner deducts losses only up " ++
            "to its at-risk amount, the rest a limited partnership loss; its negative cost at a period's end is a gain, " ++
            "later reversible as a loss; while the partnership winds up, any partner's negative cost is a gain (98(1)(c)), " ++
            "in place of 40(3.1), and so for a former member's residual interest (98.1(1)(c)). Proven: a limited partner's cost is never negative after 40(3.1), nor any partner's in a " ++
            "wind-up outside a professional partnership, a general partner outside a wind-up has no such gain, and " ++
            "deductible plus limited partnership loss is the share of losses."
          lean := [``Partnership.Member.income, ``Partnership.Member.taxableCapitalGains, ``Partnership.Member.acbBefore,
            ``Partnership.Member.deemedGain, ``Partnership.Member.acbAfter, ``Partnership.Member.electableLoss,
            ``Partnership.Member.atRisk, ``Partnership.Member.deductibleLoss, ``Partnership.Member.limitedPartnershipLoss,
            ``Partnership.Member.nextOpening, ``Partnership.Member.lplDeduction, ``Partnership.Member.lplDeduction_le, ``Partnership.Member.limited_nonneg, ``Partnership.Member.general_no_gain,
            ``Partnership.Member.at_risk_limit, ``Partnership.Member.windingUpGain, ``Partnership.Member.winding_up_nonneg, ``Partnership.Member.residual_nonneg] },
        { id := "R102", kind := .law, title := "Transferring property to a partnership", citation := "ITA 97(2)"
          statement := "By joint election, a member transfers capital property, resource property or inventory to a Canadian " ++
            "partnership at an agreed amount, as under section 85: at least the non-interest consideration and the lesser of " ++
            "value and cost, at most value; the interest's cost goes up by the proceeds over that consideration. Proven: " ++
            "never above value, and no gain at cost without other consideration."
          lean := [``TransferToPartnership.applies, ``TransferToPartnership.proceeds, ``TransferToPartnership.gain,
            ``TransferToPartnership.interestCostChange, ``TransferToPartnership.interestTCP, ``TransferToPartnership.proceeds_le_value,
            ``TransferToPartnership.rollover],
          uses := ["R17"] },
        { id := "R103", kind := .law, title := "Selling a partnership interest to an exempt or non-resident person", citation := "ITA 100(1), (1.1)"
          statement := "When a partnership interest goes to a tax-exempt person or a non-resident, only the part of the gain " ++
            "from the partnership's non-depreciable capital property is half taxable; the rest is fully taxable. Proven: " ++
            "never less than the ordinary half, never more than the whole gain, unchanged when all the gain is from " ++
            "capital property."
          lean := [``PartnershipInterestSale.applies, ``PartnershipInterestSale.taxableGain, ``PartnershipInterestSale.half_le,
            ``PartnershipInterestSale.le_gain, ``PartnershipInterestSale.all_capital] },
        { id := "R104", kind := .law, title := "Safe income, and who is related for section 55", citation := "ITA 55(5)(a) to (e); 55(2.1)(c)"
          statement := "Safe income is the income earned or realized after 1971 and before the safe-income determination time " ++
            "that could reasonably be considered to contribute to the gain on the share: income plus untaxed capital gains " ++
            "while public (55(5)(b)), income without 113 deductions in the capital dividend account while private ((c)), and " ++
            "the lesser of tax-free surplus and value for a foreign affiliate ((d)); expected income is not income ((a)). " ++
            "For section 55, siblings, trusts and 251(3) are read differently ((e)). Proven: nothing after the determination " ++
            "time or before 1972, a foreign affiliate never above its shares' value, a private corporation's untaxed gains " ++
            "left out, a share's portion never above what was earned, and the relationships of (e)."
          lean := [``SafeIncome.Period.earned, ``SafeIncome.Period.safeIncome, ``SafeIncome.total, ``SafeIncome.withSafeIncome,
            ``SafeIncome.Relationship.related, ``SafeIncome.after_determination_time, ``SafeIncome.before_1972,
            ``SafeIncome.foreign_le_value, ``SafeIncome.private_untaxed_gains, ``SafeIncome.private_le, ``SafeIncome.safeIncome_le,
            ``SafeIncome.siblings_not_related, ``SafeIncome.trust_not_related, ``SafeIncome.withSafeIncome_safeIncome],
          uses := ["R23"] },
        { id := "R105", kind := .law, title := "Butterfly reorganizations", citation := "ITA 55(1); 55(3)(b), (3.02), (3.1) to (3.5), (6)"
          statement := "A dividend on a permitted redemption or winding-up in a reorganization where the distributing " ++
            "corporation transfers to each transferee its pro-rata share of each type of property (55(1) \"distribution\") " ++
            "escapes 55(2) (55(3)(b)), unless property came in beforehand in contemplation, a specified shareholder's interest " ++
            "or control went to an unrelated person, shares were bought in contemplation, or more than 10% of the property " ++
            "went to unrelated persons afterwards (55(3.1)). Proven: an exact pro-rata split is a distribution, a qualified " ++
            "person's sale and specified-class shares never take it away, 10% exactly is not more than 10%, related " ++
            "corporations are not tested, (3.1)(a) does not reach a specified corporation, and a qualifying butterfly " ++
            "dividend is never caught by 55(2)."
          lean := [``Butterfly.Distribution.holds, ``Butterfly.Exchange.permitted, ``Butterfly.Redemption.permitted,
            ``Butterfly.ShareClass.specified, ``Butterfly.QualifiedPersonFacts.qualified, ``Butterfly.SpecifiedCorporationFacts.specified,
            ``Butterfly.specifiedShareholder, ``Butterfly.paragraph55_3_b, ``Butterfly.qualifies, ``Butterfly.withButterfly,
            ``Butterfly.ReorganizationShare.deemedListed, ``Butterfly.exact_pro_rata, ``Butterfly.qualified_vendor,
            ``Butterfly.specified_class_only, ``Butterfly.related_after, ``Butterfly.ten_percent,
            ``Butterfly.specified_corporation_prior, ``Butterfly.butterfly_not_caught],
          uses := ["R23"] },
        { id := "R106", kind := .law, title := "A partnership that ceases to exist", citation := "ITA 98(2) to (7)"
          statement := "When a Canadian partnership winds up, distributing undivided interests in the same percentage of every " ++
            "property by joint election (98(3)), or leaving one member to carry on the business alone within 3 months (98(5)), " ++
            "each member's proceeds for its interest are the greater of its adjusted cost base and its money plus its share of " ++
            "cost amount; it takes the property at its share of cost amount, any excess of adjusted cost base designated onto " ++
            "capital properties within their unrealized gain; a depreciable property keeps its capital cost. Proven: no loss " ++
            "on the interest, the bumps never exceed the excess, no bump without capital property, no excess where money and " ++
            "cost amount cover the adjusted cost base, no gain to the partnership, no bump for a leasehold interest or option " ++
            "on depreciable property (98(7)), and no 98(3) where 85(3) applies; otherwise property goes to a partner at value (98(2)). " ++
            "A new partnership of only the old members, holding all the old property, continues it (98(6)); a newcomer breaks it."
          lean := [``PartnershipWindUp.applies, ``PartnershipWindUp.Member.proceeds, ``PartnershipWindUp.Member.bumps,
            ``PartnershipWindUp.Member.costs, ``PartnershipWindUp.Member.capitalCost, ``PartnershipWindUp.threeMonthsAfter,
            ``PartnershipWindUp.acb_le_proceeds, ``PartnershipWindUp.bumps_le_excess, ``PartnershipWindUp.no_capital_no_bump,
            ``PartnershipWindUp.no_excess, ``PartnershipWindUp.partnership_no_gain, ``PartnershipWindUp.not_with_85_3,
            ``PartnershipWindUp.Member.costs98_2, ``PartnershipWindUp.gain98_2, ``PartnershipWindUp.leasehold_no_bump,
            ``PartnershipWindUp.at_value, ``PartnershipWindUp.Continuation.continues, ``PartnershipWindUp.newcomer],
          uses := ["R101"] },
        { id := "R107", kind := .law, title := "A residual interest in a partnership", citation := "ITA 98.1(1), (2)"
          statement := "A former partner keeps its interest, as a residual interest, until its rights to be paid out are " ++
            "satisfied in full, and in any case to the end of the fiscal period in which it left, unless death, emigration or " ++
            "110.6 deem a disposition sooner; meanwhile it is not a member, except for 85(3) (or, after being paid, for gifts). " ++
            "Proven: never disposed of before that period's end otherwise, the interest continues while rights remain, and " ++
            "not a member for other purposes."
          lean := [``ResidualInterest.disposedOn, ``ResidualInterest.hasResidualInterest, ``ResidualInterest.member,
            ``ResidualInterest.continuation, ``ResidualInterest.not_before_period_end, ``ResidualInterest.continues,
            ``ResidualInterest.not_member],
          uses := ["R101"] },
        { id := "R108", kind := .law, title := "A partnership's property to a corporation, and the wind-up after", citation := "ITA 85(2), (3)"
          statement := "A partnership may roll eligible property into a taxable Canadian corporation for shares, as under 85(1), " ++
            "if the corporation and all the partners elect (85(2)). Wound up within 60 days holding only money and the " ++
            "consideration, each partner takes other property at value and the shares at its interest's adjusted cost base " ++
            "less that property, preferred first (capped at value where it also takes common), and its proceeds are their " ++
            "total cost plus money (85(3)). Proven: no rollover of a foreign partnership's real property, preferred shares " ++
            "within value where common are taken too, no gain or loss where common shares absorb the cost, and shares at " ++
            "nil where money and property exceed it."
          lean := [``PartnershipToCorporation.eligible, ``PartnershipToCorporation.applies, ``PartnershipToCorporation.proceeds,
            ``PartnershipToCorporation.WindUp.applies, ``PartnershipToCorporation.Member.preferredCost,
            ``PartnershipToCorporation.Member.commonCost, ``PartnershipToCorporation.Member.proceeds,
            ``PartnershipToCorporation.foreign_real_property, ``PartnershipToCorporation.preferred_le_value,
            ``PartnershipToCorporation.no_gain, ``PartnershipToCorporation.shares_nil],
          uses := ["R17"] },
        { id := "R109", kind := .law, title := "Losses after a loss restriction event", citation := "ITA 111(4) to (5.5)"
          statement := "On a loss restriction event, net capital losses cannot cross it (111(4)(a), (b)); accrued losses on " ++
            "capital property are realized in the year ending then ((c), (d)); gains may be elected on other capital property " ++
            "to use expiring losses ((e)); undepreciated capital cost over value is deducted (5.1); doubtful debts become bad " ++
            "debts (5.3); and earlier business losses are deductible only against the same or a similar business's income, " ++
            "while it is carried on for profit (5)(a), all subject to (5.5). Proven: elected proceeds within value and not " ++
            "below cost, the deduction within the business's income, none without the profit test or for property losses, " ++
            "no write-downs on becoming or ceasing to be exempt, and no (4)(c) write-down of depreciable property."
          lean := [``LossRestriction.netCapitalLossesLost, ``LossRestriction.capitalLossDeemed, ``LossRestriction.designatedGains,
            ``LossRestriction.CapitalProperty.deemedProceeds, ``LossRestriction.CapitalProperty.deemedAllowed,
            ``LossRestriction.uccWriteDown, ``LossRestriction.badDebts, ``LossRestriction.nonCapitalDeductible,
            ``LossRestriction.deemed_proceeds_bounds, ``LossRestriction.deduction_le_income, ``LossRestriction.not_for_profit,
            ``LossRestriction.property_loss_lost, ``LossRestriction.exempt_change, ``LossRestriction.depreciable_no_writeDown],
          uses := ["R20", "R71"] },
        { id := "R110", kind := .law, title := "Disposing of a partnership interest", citation := "ITA 100(2) to (5)"
          statement := "On disposing of a partnership interest, the gain includes any excess of the cost deductions over the " ++
            "cost and additions (100(2)); the capital loss is reduced by what 112(3.1) would deny on the partnership's shares " ++
            "(100(4)); an heir who is not a member holds a right to the partnership's property at the deceased's proceeds " ++
            "(100(3)); a later payment restoring capital is a capital loss (100(5)). Proven: a negative cost is taxed in full, " ++
            "a positive cost leaves the ordinary gain, the stop-loss never increases a loss, and a negative cost leaves no loss."
          lean := [``InterestDisposition.acb, ``InterestDisposition.negative, ``InterestDisposition.gain, ``InterestDisposition.loss,
            ``InterestDisposition.Inherited.cost, ``InterestDisposition.Payment.capitalLoss, ``InterestDisposition.amalgamationProceeds,
            ``InterestDisposition.negative_taxed, ``InterestDisposition.positive_cost, ``InterestDisposition.loss_le,
            ``InterestDisposition.no_loss_with_negative],
          uses := ["R101"] },
        { id := "R111", kind := .law, title := "What an amalgamated corporation inherits", citation := "ITA 87(2)(b), (d), (g), (z.1), (aa); 87(2.1), (2.11), (11)"
          statement := "The new corporation takes inventory at the predecessors' values, each class of depreciable property " ++
            "at their capital cost and undepreciated capital cost, their reserves back into income, their capital dividend " ++
            "accounts (unless 83(2.1) would reach one), their refundable dividend tax on hand if private, and their losses; on " ++
            "a vertical amalgamation it continues the parent for losses, and the parent's shares and the subsidiary's property " ++
            "are treated as on an 88(1) winding-up. Proven: each class continues at its undepreciated capital cost, a tainted " ++
            "account is left out, a public corporation inherits no refundable tax, and the parent has no loss on the shares."
          lean := [``AmalgamationContinuity.inventoryCost, ``AmalgamationContinuity.capitalCost, ``AmalgamationContinuity.ucc,
            ``AmalgamationContinuity.reservesIncluded, ``AmalgamationContinuity.cda, ``AmalgamationContinuity.eligibleRDTOH,
            ``AmalgamationContinuity.nonEligibleRDTOH, ``AmalgamationContinuity.nonCapitalLosses,
            ``AmalgamationContinuity.verticalShareProceeds, ``AmalgamationContinuity.verticalCosts,
            ``AmalgamationContinuity.ucc_continues, ``AmalgamationContinuity.tainted_excluded,
            ``AmalgamationContinuity.public_no_rdtoh, ``AmalgamationContinuity.vertical_no_loss],
          uses := ["R32", "R33"] },
        { id := "R112", kind := .law, title := "Part III tax on an excessive capital dividend election", citation := "ITA 184(2) to (5)"
          statement := "A capital dividend elected beyond the capital dividend account bears Part III tax of 3/5 of the excess " ++
            "(184(2)), unless the corporation elects, with its shareholders' concurrence and within 30 months (or all " ++
            "concurring), to treat the excess as a separate taxable dividend, part of which it may elect on again (184(3) to " ++
            "(5)). Proven: a valid election removes the tax, there is none within the account, the separate dividends make " ++
            "up the excess, and for exempt shareholders only the time limit matters."
          lean := [``ExcessiveElection.Election.valid, ``ExcessiveElection.tax, ``ExcessiveElection.identifiedPart,
            ``ExcessiveElection.identifiedCapital, ``ExcessiveElection.taxablePart, ``ExcessiveElection.portion,
            ``ExcessiveElection.elected_no_tax, ``ExcessiveElection.within_account, ``ExcessiveElection.parts_sum,
            ``ExcessiveElection.exempt_only_time],
          uses := ["R26"] },
        { id := "R113", kind := .law, title := "Capital dividends on shares bought for them, and late elections", citation := "ITA 83(2.1) to (4)"
          statement := "A capital dividend on a share acquired with a main purpose of receiving it is a taxable dividend " ++
            "(83(2.1)), unless it distributes life insurance proceeds (2.3), or goes to an individual (2.2) or a related " ++
            "corporation (2.4) from an account substantially all of which is untainted; a late election is deemed in time " ++
            "on paying the lesser of 1% a year of the dividend and $500 a year, by months or parts (83(3), (4)). Proven: " ++
            "never taxable without the purpose or on a life insurance distribution, always so for other recipients, and the " ++
            "penalty never more than $500 a year."
          lean := [``CapitalDividendRules.taxable, ``CapitalDividendRules.excepted, ``CapitalDividendRules.monthsOrParts,
            ``CapitalDividendRules.LateElection.penalty, ``CapitalDividendRules.LateElection.valid, ``CapitalDividendRules.no_purpose,
            ``CapitalDividendRules.life_insurance, ``CapitalDividendRules.other_recipient, ``CapitalDividendRules.penalty_le],
          uses := ["R26"] },
        { id := "R114", kind := .law, title := "Winding up a Canadian corporation", citation := "ITA 88(2), (2.1)"
          statement := "When a Canadian corporation (not under 88(1)) distributes all or substantially all its property on " ++
            "winding up, the property is deemed sold at value for its capital dividend account, and the 84(2) dividend splits " ++
            "into a capital dividend up to that account (if elected), a part not a dividend up to its pre-1972 capital surplus, " ++
            "and a taxable dividend, shared by shares held. Proven: the parts make up the dividend, the capital dividend " ++
            "never exceeds the account, and without an election none of it is a capital dividend."
          lean := [``WindingUpCanadian.applies, ``WindingUpCanadian.accountBefore, ``WindingUpCanadian.capitalPart,
            ``WindingUpCanadian.notDividend, ``WindingUpCanadian.taxablePart, ``WindingUpCanadian.portion,
            ``WindingUpCanadian.parts_sum, ``WindingUpCanadian.capital_le_account, ``WindingUpCanadian.no_election],
          uses := ["R26", "R64"] },
        { id := "R115", kind := .law, title := "Shares sold by a non-resident to a non-arm's length Canadian corporation", citation := "ITA 212.1(1), (1.1), (1.2), (3)(a), (4); 212(2)"
          statement := "When a non-resident sells shares of a Canadian corporation to a non-arm's length Canadian corporation " ++
            "connected with it, consideration other than the purchaser's shares above the shares' paid-up capital is a " ++
            "dividend (from the purchaser, or from the subject corporation where the purchaser controlled the vendor), with " ++
            "Part XIII tax; the paid-up capital of the purchaser's new shares is ground down; with no consideration, the " ++
            "value not reflected in the purchaser's shares is deemed received; not where the purchaser buys from a " ++
            "non-resident corporation it controls. Proven: no dividend within paid-up capital, a small controlling group is " ++
            "never at arm's length, the (4) exception, and no class ground down by more than its increase."
          lean := [``NonResidentSurplusStripping.applies, ``NonResidentSurplusStripping.consideration, ``NonResidentSurplusStripping.dividend,
            ``NonResidentSurplusStripping.payer, ``NonResidentSurplusStripping.pucReduction, ``NonResidentSurplusStripping.partXIII,
            ``NonResidentSurplusStripping.within_puc, ``NonResidentSurplusStripping.small_group,
            ``NonResidentSurplusStripping.controlled_vendor, ``NonResidentSurplusStripping.reduction_le],
          uses := ["R18", "R82"] },
        { id := "R116", kind := .law, title := "Borrowed money after the source of income is lost", citation := "ITA 20.1(1) to (4), (6)"
          statement := "Borrowed money used for capital property (not real or depreciable property) that is sold or stops earning " ++
            "income is deemed still used to earn income to the extent it exceeds what the consideration (or value) accounts " ++
            "for (20.1(1)); when a business ceases, its borrowing is deemed used for each property later disposed of, up to its " ++
            "value, and the rest still used in the business (20.1(2), (3)); the interest on what is deemed used stays " ++
            "deductible. Proven: never more than was borrowed, a kept property's lost value stays deductible, real and " ++
            "depreciable property get nothing, and never more allocated than was outstanding."
          lean := [``LostSource.Property.accountedFor, ``LostSource.Property.continuing, ``LostSource.allocate, ``LostSource.remaining,
            ``LostSource.deductibleInterest, ``LostSource.continuing_le, ``LostSource.decline, ``LostSource.ineligible,
            ``LostSource.allocated_le, ``LostSource.nothing_disposed],
          uses := ["R49"] },
        { id := "R117", kind := .law, title := "Stock dividends, forgiven debts, sales tax and relatives of shareholders", citation := "ITA 15(1.1) to (1.4), (7), (9)"
          statement := "A stock dividend paid to shift value from a specified shareholder is income at its value beyond what " ++
            "82(1) includes (15(1.1)); a forgiven shareholder debt is a benefit of the forgiven amount (15(1.2), (1.21)); costs " ++
            "include sales tax (15(1.3)); and a benefit to an individual not at arm's length with, or affiliated with, a " ++
            "shareholder is the shareholder's, unless included in someone's income or the individual is an excluded trust " ++
            "(15(1.4)); an 80.4 deemed interest benefit is a 15(1) benefit, unless 6(9) or 12(1)(w) applies (15(9)), whatever " ++
            "the corporation's residence (15(7)). Proven: never more than the stock dividend's value, nothing without the purpose, nothing forgiven when " ++
            "paid in full, and no attribution to the shareholder for an excluded trust or an arm's length person."
          lean := [``BenefitRules.StockDividend.inclusion, ``BenefitRules.Forgiveness.forgiven, ``BenefitRules.costWithTax,
            ``BenefitRules.Relative.attributed, ``BenefitRules.Relative.forShareholder, ``BenefitRules.stock_le,
            ``BenefitRules.no_purpose, ``BenefitRules.paid_in_full, ``BenefitRules.excluded_trust, ``BenefitRules.arms_length,
            ``BenefitRules.from80_4, ``BenefitRules.benefit_80_4, ``BenefitRules.employment_80_4],
          uses := ["R65"] },
        { id := "R118", kind := .law, title := "Indirect payments and conferred benefits", citation := "ITA 56(2); 246(1), (2)"
          statement := "A payment made at a taxpayer's direction to someone else, for the taxpayer's benefit or as a benefit it " ++
            "wished to confer, is the taxpayer's income to the extent it would be if paid to the taxpayer (56(2)); a benefit " ++
            "conferred by any means is income (or, for a non-resident, a Part XIII payment) to the extent not otherwise " ++
            "included and that it would be as a direct payment, except in a bona fide arm's length bargain (246). Proven: " ++
            "never more than would be income if paid directly, nothing that would not be, no benefit at arm's length, and " ++
            "no double counting."
          lean := [``IndirectBenefits.Payment.applies, ``IndirectBenefits.Payment.inclusion, ``IndirectBenefits.Benefit.amount246,
            ``IndirectBenefits.Benefit.inclusion, ``IndirectBenefits.Benefit.partXIIIPayment, ``IndirectBenefits.payment_le,
            ``IndirectBenefits.not_income, ``IndirectBenefits.arms_length, ``IndirectBenefits.no_double] },
        { id := "R119", kind := .law, title := "Support paid to others, and before the order", citation := "ITA 56.1(1) to (3); 60.1(1) to (3)"
          statement := "Support paid to a third party for the recipient or the recipient's children is paid to the recipient " ++
            "(56.1(1), 60.1(1)); where the order or agreement says so, expenses paid for their maintenance (not the payer's " ++
            "home or other tangible property), less home costs over a fifth of the home loans, are a periodic allowance at the " ++
            "recipient's discretion (56.1(2), 60.1(2)); amounts paid in the year or the year before that the order or " ++
            "agreement covers are paid under it, and it is deemed made when the first was (56.1(3), 60.1(3)). Proven: never " ++
            "more than the qualifying expenses, nothing without the clause, the payer's home and other property excluded, " ++
            "and never deemed made later than it was."
          lean := [``ThirdPartySupport.Expense.inA, ``ThirdPartySupport.paraA, ``ThirdPartySupport.paraB, ``ThirdPartySupport.deemedAllowance,
            ``ThirdPartySupport.Prior.deemedPaid, ``ThirdPartySupport.Prior.deemedMade, ``ThirdPartySupport.allowance_le,
            ``ThirdPartySupport.needs_provision, ``ThirdPartySupport.excluded_kinds, ``ThirdPartySupport.deemed_not_later],
          uses := ["R59"] },
        { id := "R120", kind := .law, title := "A building sold with its land", citation := "ITA 13(21.1)"
          statement := "A building sold for less than the lesser of its undepreciated cost and capital cost, with its land, has " ++
            "its proceeds raised (to at most the greater of its value and that tax value) by the land's gain, and the land's " ++
            "proceeds lowered to match, so a terminal loss on the building is set against the gain on the land (13(21.1)(a)); " ++
            "if the land was owned before but not sold with it, half the shortfall is added to the building's proceeds (b). " ++
            "Proven: nothing changes when not triggered, the building's proceeds within the cap, the total proceeds only " ++
            "reallocated, and half denied under (b)."
          lean := [``BuildingAndLand.taxValue, ``BuildingAndLand.applies, ``BuildingAndLand.buildingProceeds, ``BuildingAndLand.landProceeds,
            ``BuildingAndLand.not_applies, ``BuildingAndLand.building_le, ``BuildingAndLand.total_kept, ``BuildingAndLand.half_denied],
          uses := ["R24"] },
        { id := "R121", kind := .law, title := "Change of use, mixed use and non-arm's length transfers of depreciable property", citation := "ITA 13(7)(a) to (e)"
          statement := "Depreciable property put to personal use is disposed of and reacquired at value (13(7)(a)); put to " ++
            "income use, it is acquired at the lesser of value and cost plus half the gain (b); mixed use is pro rata (c); a " ++
            "change in the proportion is a further acquisition or a disposition (d); bought from a non-arm's length person at " ++
            "more than its cost, its capital cost is that cost plus half the gain (e), so capital cost allowance is not claimed " ++
            "on the untaxed half. Proven: never more than the value under (b), the value where it is below cost, the income " ++
            "part never exceeds the whole, unchanged at the transferor's cost, and only half the gain added under (e)."
          lean := [``ChangeOfUse.toPersonal, ``ChangeOfUse.toIncome, ``ChangeOfUse.mixedUse, ``ChangeOfUse.increase, ``ChangeOfUse.decrease,
            ``ChangeOfUse.Transfer.capitalCost, ``ChangeOfUse.toIncome_le, ``ChangeOfUse.toIncome_loss, ``ChangeOfUse.mixed_le,
            ``ChangeOfUse.transfer_at_cost, ``ChangeOfUse.transfer_half],
          uses := ["R24"] },
        { id := "R122", kind := .law, title := "Replacing depreciable property, and when an involuntary disposition happens", citation := "ITA 13(4), (4.1); 44(2), (4) to (6)"
          statement := "Depreciable property expropriated, destroyed or stolen, or a former business property, that is replaced " ++
            "in time defers its recapture, up to what was spent on the replacement, by moving that amount to the replacement's " ++
            "class (13(4)); an involuntary disposition happens at the earliest of agreeing to compensation, its final " ++
            "determination, two years after the loss without proceedings, death or emigration, and a winding-up (44(2)); the " ++
            "13(4) and 44(1) elections go together (44(4)); a building's gain may be moved to its land (44(6)). Proven: never " ++
            "more deferred than the recapture or the amount spent, the total credited unchanged, and the parts' total unchanged."
          lean := [``ReplacementDepreciable.Replacement.qualifies, ``ReplacementDepreciable.applies, ``ReplacementDepreciable.reduction,
            ``ReplacementDepreciable.creditedProceeds, ``ReplacementDepreciable.replacementCredit, ``ReplacementDepreciable.Timing.disposedOn,
            ``ReplacementDepreciable.reallocate, ``ReplacementDepreciable.reduction_le_recapture, ``ReplacementDepreciable.reduction_le_spent,
            ``ReplacementDepreciable.conserved, ``ReplacementDepreciable.reallocate_total],
          uses := ["R24", "R28"] },
        { id := "R123", kind := .law, title := "The eligible amount of a gift, and split receipting", citation := "ITA 248(30) to (33)"
          statement := "A gift's eligible amount is the value given less the advantage: the benefits the donor (or a " ++
            "non-arm's length person) receives related to it, and any limited-recourse debt (248(31), (32)); an advantage of " ++
            "up to 80% of the value, or more with an established intention to give, does not disqualify it (248(30)); a " ++
            "benefit received costs its value (248(33)). Proven: never more than the value given, never disqualified within " ++
            "80%, and the whole value with no advantage."
          lean := [``EligibleAmount.Gift.advantage, ``EligibleAmount.Gift.qualifies, ``EligibleAmount.Gift.eligibleAmount,
            ``EligibleAmount.Benefit.cost, ``EligibleAmount.eligible_le, ``EligibleAmount.within_80, ``EligibleAmount.no_advantage],
          uses := ["R43"] },
        { id := "R124", kind := .law, title := "Designating the proceeds of a gift of capital property, and gifts of art", citation := "ITA 118.1(5.4), (6), (7), (7.1)"
          statement := "A donor of capital property worth more than its tax cost designates its proceeds, which are also the " ++
            "gift's value, anywhere from the greater of the advantage and the tax cost up to the value (118.1(5.4), (6)); an " ++
            "artist's cultural gift of a work from inventory is at its cost amount (or the advantage), and a charitable gift " ++
            "of one at a designated amount within the same kind of bounds (118.1(7), (7.1)). Proven: never above the value, " ++
            "never below the tax cost (no designated loss), designating the tax cost gives no gain, and the artist's cultural " ++
            "gift is at cost while the gift keeps its value."
          lean := [``GiftDesignation.Gift.taxCost, ``GiftDesignation.Gift.applies, ``GiftDesignation.Gift.proceeds,
            ``GiftDesignation.Gift.eligibleAmount, ``GiftDesignation.Art.proceeds, ``GiftDesignation.Art.giftValue,
            ``GiftDesignation.proceeds_le, ``GiftDesignation.no_loss, ``GiftDesignation.at_cost, ``GiftDesignation.cultural_art],
          uses := ["R43", "R123"] },
        { id := "R125", kind := .law, title := "Gifts on death, and when a gift can be claimed", citation := "ITA 118.1(1) \"total charitable gifts\" (c); 118.1(4.1) to (5.2)"
          statement := "A gift by will, a designated-beneficiary payment of insurance or a registered plan to a charity, and a " ++
            "gift by the estate are made by the estate when transferred (118.1(4.1), (5), (5.2)); within 60 months, of " ++
            "property from the death, they are graduated rate estate gifts, claimable on the deceased's last two returns or by " ++
            "the estate (118.1(5.1)); a living gift is claimable in its year and the next five, and in the year of death also " ++
            "the year before. Proven: a bequest can be claimed in the year of death, designated payments are graduated rate " ++
            "estate gifts, none after 60 months on the deceased's return, and none before the year given."
          lean := [``GiftsOnDeath.Gift.byEstate, ``GiftsOnDeath.Gift.greGift, ``GiftsOnDeath.Gift.individualMayClaim,
            ``GiftsOnDeath.Gift.estateMayClaim, ``GiftsOnDeath.will_in_death_year, ``GiftsOnDeath.designated_gre,
            ``GiftsOnDeath.after_60_months, ``GiftsOnDeath.not_before],
          uses := ["R43"] },
        { id := "R126", kind := .law, title := "Gifts of non-qualifying securities, and loanbacks", citation := "ITA 118.1(13) to (16), (18)"
          statement := "A gift of the donor's own unlisted shares or debt (or a non-arm's length person's), unless an excepted " ++
            "gift, is not made until, within 60 months, the security stops being non-qualifying (then of the lesser of its value " ++
            "then and when given) or the donee disposes of it (the lesser of the consideration and the value when given); " ++
            "after the donor's death, in the year of death; a gift is reduced by any loanback. Proven: never more than the " ++
            "value when given, nothing if never released, and a loanback never increases the gift."
          lean := [``NonQualifyingSecurities.Gift.release, ``NonQualifyingSecurities.Gift.deemedGift, ``NonQualifyingSecurities.Gift.effectiveMonth,
            ``NonQualifyingSecurities.Gift.amount, ``NonQualifyingSecurities.Loanback.giftValue, ``NonQualifyingSecurities.deemed_le,
            ``NonQualifyingSecurities.amount_le, ``NonQualifyingSecurities.never_made, ``NonQualifyingSecurities.loanback_le],
          uses := ["R43", "R123"] },
        { id := "R127", kind := .law, title := "Excepted gifts, and options granted to a qualified donee", citation := "ITA 118.1(19), (21) to (24)"
          statement := "A gift of shares at arm's length to a donee other than a private foundation is an excepted gift " ++
            "(118.1(19)). Granting an option to a donee is not a gift (118.1(21)); if it is exercised for no more than 80 " ++
            "percent of the value (or with an intention to give), the proceeds are the value and the rest a gift (118.1(22), " ++
            "(23)); if the donee sells it, the individual disposes of a deemed property for the lesser of the value and what " ++
            "the donee received, and the excess over what the donee paid is a gift (118.1(24)). Proven: the gift and the " ++
            "consideration make up the value, an exercise within 80 percent is a gift, a sold option's gift is its gain and " ++
            "never above the value, and no gift to a private foundation is excepted."
          lean := [``OptionsToDonees.Excepted.holds, ``OptionsToDonees.Exercised.applies, ``OptionsToDonees.Exercised.proceeds,
            ``OptionsToDonees.Exercised.gift, ``OptionsToDonees.Sold.proceeds, ``OptionsToDonees.Sold.gift,
            ``OptionsToDonees.exercised_split, ``OptionsToDonees.within_80, ``OptionsToDonees.sold_gift_le,
            ``OptionsToDonees.private_foundation],
          uses := ["R43"] },
        { id := "R128", kind := .law, title := "Property returned to a donor", citation := "ITA 118.1(25) to (27)"
          statement := "When a qualified donee returns receipted property, or compensation or a substitute for it, the original " ++
            "transfer was neither a disposition nor a gift; for other property, the donor disposes of the original then for the " ++
            "greater of the returned property's value and the original's, and the gift is cut to the excess of the original " ++
            "value over the returned value (118.1(25), (26)); above $50, the donee files an information return (118.1(27)). " ++
            "Proven: the property itself returned leaves no gift or disposition, and the surviving gift never exceeds the " ++
            "original value and, with the returned value, covers it."
          lean := [``ReturnedProperty.proceeds, ``ReturnedProperty.gift, ``ReturnedProperty.informationReturn,
            ``ReturnedProperty.same_returned, ``ReturnedProperty.gift_le],
          uses := ["R43"] },
        { id := "R129", kind := .law, title := "Partnership gifts, commuters, certified values, ecological servitudes", citation := "ITA 118.1(8) to (12), (17)"
          statement := "A partner is deemed to give its share of a partnership's gift (118.1(8)); a border commuter's gifts to US " ++
            "charities count (118.1(9)); a value certified by the Cultural Property Export Review Board or the Minister of the " ++
            "Environment within two years governs (118.1(10), (10.1), (11)); a conservation servitude is valued at no less than " ++
            "the fall in the land's value (118.1(12)); a loanback reduces only one gift (118.1(17)). Proven: a partner's share " ++
            "never exceeds the gift, a servitude never below the land's loss, and a loanback not counted twice."
          lean := [``GiftRules.partnerShare, ``GiftRules.Commuter.qualifies, ``GiftRules.certifiedValue, ``GiftRules.Ecological.value,
            ``GiftRules.remainingLoanback, ``GiftRules.share_le, ``GiftRules.servitude_ge, ``GiftRules.no_double],
          uses := ["R43"] },
        { id := "R130", kind := .law, title := "Medical expenses: attendant care, travel and reimbursements", citation := "ITA 118.2(2)(b.1), (g), (h); 118.2(3), (4)"
          statement := "Attendant care for a patient eligible for the disability credit counts up to $10,000 ($20,000 in the year " ++
            "of death); fares for medical travel of 40 km or more, and other reasonable travel costs from 80 km, where the " ++
            "services are not available locally (with a reasonable amount for a vehicle where no transport is available); " ++
            "employer-paid amounts included in income count, and amounts anyone named may be reimbursed for do not, unless " ++
            "the reimbursement is taxed. Proven: attendant care never over $20,000, nothing for a trip under 40 km, and " ++
            "nothing for a fully reimbursed untaxed expense."
          lean := [``MedicalExpenseRules.attendantCare, ``MedicalExpenseRules.Trip.expense, ``MedicalExpenseRules.net,
            ``MedicalExpenseRules.withEmployerPaid, ``MedicalExpenseRules.attendant_le, ``MedicalExpenseRules.short_trip,
            ``MedicalExpenseRules.reimbursed],
          uses := ["R50"] },
        { id := "R131", kind := .law, title := "The refundable medical expense supplement", citation := "ITA 122.51(1), (2)"
          statement := "A resident individual 18 or over with enough earned income is paid the lesser of the maximum and a " ++
            "quarter of the medical expenses claimed (and of the section 64 deduction), less 5 percent of family adjusted " ++
            "income over the threshold; the three amounts are indexed. Proven: the 2024 and 2025 indexed amounts, never more " ++
            "than the maximum, and the full amount at or below the threshold."
          lean := [``MedicalSupplement.maximum, ``MedicalSupplement.threshold, ``MedicalSupplement.minimumIncome,
            ``MedicalSupplement.eligible, ``MedicalSupplement.paraA, ``MedicalSupplement.paraB, ``MedicalSupplement.supplement,
            ``MedicalSupplement.amounts, ``MedicalSupplement.supplement_le, ``MedicalSupplement.below_threshold],
          uses := ["R50", "R56"] },
        { id := "R132", kind := .law, title := "The disability supports deduction", citation := "ITA 64"
          statement := "A taxpayer deducts the disability supports paid to work, run a business, study or do research (less " ++
            "assistance), up to earned income plus, for a student, the least of $15,000, $375 a week of attendance and the " ++
            "rest of income. Proven: never more than the supports net of assistance, nor (not a student) than earned income, " ++
            "and the student allowance never over $15,000."
          lean := [``DisabilitySupports.studentAmount, ``DisabilitySupports.cap, ``DisabilitySupports.deduction,
            ``DisabilitySupports.deduction_le_net, ``DisabilitySupports.not_student, ``DisabilitySupports.student_le] },
        { id := "R133", kind := .law, title := "What a medical expense is", citation := "ITA 118.2(2)(a)-(v)"
          statement := "A medical expense is an amount paid for one of the purposes the paragraphs list, where that paragraph's " ++
            "conditions are met: practitioners and hospitals, attendants and nursing homes, devices, drugs, travel, " ++
            "renovations, therapy and the rest. Most count in full; a move counts up to $2,000 for all claimants, an adapted " ++
            "van up to the lesser of $5,000 and 20 percent of its price, a prescribed device up to the prescribed amount, " ++
            "health plan premiums net of any business deduction, and gluten-free food only for its extra cost; attendant care " ++
            "under (b.1) is capped for the year. Proven: never more than was paid, a move within $2,000 less what others " ++
            "claim, a van within $5,000, attendant care within $20,000, and nothing when the conditions are not met."
          lean := [``MedicalExpenseList.Kind, ``MedicalExpenseList.Expense.amount, ``MedicalExpenseList.attendantCareTotal,
            ``MedicalExpenseList.total, ``MedicalExpenseList.excludesDisabilityCredit, ``MedicalExpenseList.amount_le,
            ``MedicalExpenseList.moving_le, ``MedicalExpenseList.van_le, ``MedicalExpenseList.attendant_le,
            ``MedicalExpenseList.not_met],
          uses := ["R50"] },
        { id := "R134", kind := .law, title := "Property lent or transferred to a trust", citation := "ITA 74.3"
          statement := "Where an individual lends or transfers property to a trust in which a spouse, or a minor child, niece " ++
            "or nephew, is beneficially interested, the income that person receives from the trust is attributed back up " ++
            "to their share of the trust's income from the property, and the capital gains the trust designates to them " ++
            "up to its net gains from the property. Proven: never more than the person received or was designated, never " ++
            "more than the trust's net gain, and, where all are designated persons throughout, never more in total than " ++
            "the trust's income from the property."
          lean := [``TrustAttribution.denominator, ``TrustAttribution.income, ``TrustAttribution.gain,
            ``TrustAttribution.income_le, ``TrustAttribution.gain_le, ``TrustAttribution.total_le] },
        { id := "R135", kind := .law, title := "Interest-free and low-interest loans", citation := "ITA 56(4.1)-(4.3)"
          statement := "Income from property lent, or bought with a loan, by a non-arm's length individual (or a trust one " ++
            "funded) is the lender's, where one of the main reasons for the loan was to shift income to reduce tax, unless " ++
            "interest was charged at the prescribed or an arm's length rate and paid within 30 days after each year; " ++
            "income 74.1 or 75(2) already attributes is left to them. Proven: never more than the income, nothing on a " ++
            "commercial loan, nothing twice with 74.1, and a repayment's share never more than the other property's income."
          lean := [``LoanAttribution.applies, ``LoanAttribution.attributed, ``LoanAttribution.repaymentShare,
            ``LoanAttribution.attributed_le, ``LoanAttribution.commercial_loan, ``LoanAttribution.no_double,
            ``LoanAttribution.repaymentShare_le] },
        { id := "R136", kind := .law, title := "The small business deduction", citation := "ITA 125(1), (1.1), (3.2), (6)-(10); 125(7)"
          statement := "A CCPC deducts 19% (by days, 17.5% before 2018 and 18% in 2018) of the least of its active business " ++
            "income from Canada, its taxable income (less foreign tax credit amounts) and its business limit. Income " ++
            "through a partnership counts only up to the corporation's share of a $500,000 limit (or what a partner " ++
            "assigns to a designated member), and income from serving a related private corporation only up to the " ++
            "business limit that corporation assigns; losses absorb partnership income above the limit first; partnerships " ++
            "kept apart, controlled by public or non-resident owners, or serving related corporations give nothing; and a " ++
            "personal services business is not an active business. Proven: the partnership limit is at most $500,000, " ++
            "a partnership's eligible income is within its net income and limit, a publicly controlled partnership gives " ++
            "nothing, the deduction is at most 19% of the least amount, and exactly that after 2018."
          lean := [``SmallBusinessDeduction.Partnership.businessLimit, ``SmallBusinessDeduction.Partnership.a,
            ``SmallBusinessDeduction.Partnership.excess, ``SmallBusinessDeduction.Partnership.loss,
            ``SmallBusinessDeduction.Partnership.foreignOrPublic, ``SmallBusinessDeduction.counted,
            ``SmallBusinessDeduction.specifiedPartnershipIncome, ``SmallBusinessDeduction.specifiedPartnershipLoss,
            ``SmallBusinessDeduction.specifiedCorporateIncome, ``SmallBusinessDeduction.paraA, ``SmallBusinessDeduction.paraB,
            ``SmallBusinessDeduction.paraC, ``SmallBusinessDeduction.least, ``SmallBusinessDeduction.deduction,
            ``SmallBusinessDeduction.assignable, ``SmallBusinessDeduction.personalServicesBusiness,
            ``SmallBusinessDeduction.Partnership.businessLimit_le, ``SmallBusinessDeduction.Partnership.a_le,
            ``SmallBusinessDeduction.Partnership.public_nil, ``SmallBusinessDeduction.deduction_le,
            ``SmallBusinessDeduction.after_2018] },
        { id := "R137", kind := .law, title := "Debt forgiveness", citation := "ITA 80"
          statement := "When a commercial debt is settled for less than its principal (or issue price), the forgiven amount " ++
            "reduces, in order, the debtor's non-capital, farm and restricted farm losses; then (at the inclusion rate) " ++
            "business investment losses and net capital losses; then, as designated, depreciable property and resource " ++
            "pools; then, each only once the earlier ones are used to the maximum, the cost of capital property, of shares " ++
            "and debts of other corporations, and of related shares and partnership interests; it may give a capital gain " ++
            "against the year's capital losses; and half of what remains (all of it for a partnership) is income, with " ++
            "related-share designations brought back in up to the residual balance. Proven: the steps and what remains " ++
            "add up to the forgiven amount, a debt forgiven within ordinary losses gives no income, a corporation includes " ++
            "at most half, and a bankrupt has nothing forgiven."
          lean := [``DebtForgiveness.forgiven, ``DebtForgiveness.reduceOldest, ``DebtForgiveness.stage, ``DebtForgiveness.run,
            ``DebtForgiveness.nonCapitalLeft, ``DebtForgiveness.inclusion, ``DebtForgiveness.conserved,
            ``DebtForgiveness.within_losses, ``DebtForgiveness.inclusion_le, ``DebtForgiveness.bankrupt_nil] },
        { id := "R138", kind := .law, title := "Relief from the debt forgiveness inclusion", citation := "ITA 61.2-61.4"
          statement := "An individual may deduct the 80(13) inclusion except 20% of income over $40,000; an insolvent " ++
            "corporation deducts all of it except twice its net worth (assets, taxes paid and recent distributions to " ++
            "insiders, less liabilities, distress preferred shares and half its other income), unless it manufactured the " ++
            "insolvency; and a corporation or trust may spread the rest over five years by a reserve of 4/5, 3/5, 2/5 and " ++
            "1/5. Proven: an individual with $40,000 or less of other income deducts it all, the corporate deduction never " ++
            "exceeds the inclusion and is all of it when insolvent and none of it when worth half, and the first year's " ++
            "reserve is at most 4/5."
          lean := [``DebtForgivenessRelief.Individual.limit, ``DebtForgivenessRelief.Corporation.e,
            ``DebtForgivenessRelief.Corporation.netWorth, ``DebtForgivenessRelief.Corporation.deduction,
            ``DebtForgivenessRelief.Reserve.paraA, ``DebtForgivenessRelief.Reserve.paraB, ``DebtForgivenessRelief.Reserve.limit,
            ``DebtForgivenessRelief.individual_low_income, ``DebtForgivenessRelief.deduction_le,
            ``DebtForgivenessRelief.insolvent, ``DebtForgivenessRelief.solvent, ``DebtForgivenessRelief.reserve_first_year],
          uses := ["R137"] },
        { id := "R139", kind := .law, title := "The deferred gain on surrender, and transferring a forgiven amount", citation := "ITA 80.03; 80.04"
          statement := "Where shares or an interest whose cost was reduced by forgiven amounts are surrendered on a winding-up, " ++
            "amalgamation or trust or partnership distribution, the reductions beyond the gain are a capital gain, unless " ++
            "designated as forgiven debt; and a debtor that has used its own pools to the maximum may, by a filed agreement, " ++
            "transfer a forgiven amount to a related corporation or partnership, which is treated as forgiven it, the debtor " ++
            "staying liable for 30% of it in the transferee's taxes. Proven: the designation and the gain add up to the " ++
            "excess, no gain where the reductions are covered, the transferee is forgiven what the debtor takes out, and " ++
            "the liability limit."
          lean := [``ForgivenAmountTransfers.Surrender.excess, ``ForgivenAmountTransfers.Surrender.deemedGain,
            ``ForgivenAmountTransfers.Surrender.forgiven, ``ForgivenAmountTransfers.Surrender.settlement,
            ``ForgivenAmountTransfers.Surrender.deemedQualified, ``ForgivenAmountTransfers.Agreement.effective,
            ``ForgivenAmountTransfers.Agreement.c, ``ForgivenAmountTransfers.Agreement.transferee,
            ``ForgivenAmountTransfers.Agreement.liabilityCap, ``ForgivenAmountTransfers.designate_split,
            ``ForgivenAmountTransfers.covered, ``ForgivenAmountTransfers.transferred_forgiven,
            ``ForgivenAmountTransfers.liability_le], uses := ["R137"] },
        { id := "R140", kind := .law, title := "Deemed settlements of debts", citation := "ITA 80.01"
          statement := "A debt between corporations that amalgamate, or between a parent and a subsidiary wound into it (on " ++
            "election), is settled at the holder's cost; a debt bought by a non-arm's length person (or one with a 25% " ++
            "interest) for less than 80% of its principal is settled at that price; a debt to an unrelated creditor that " ++
            "becomes statute-barred is settled for nothing; and half of a later payment beyond what was left unforgiven is " ++
            "deducted. Proven: a debt bought at 80% or more, or never held at arm's length, is not settled by parking; " ++
            "the forgiven amount on parking is the principal less the price; and the later deduction is at most half the " ++
            "payment."
          lean := [``DeemedSettlements.significantInterest, ``DeemedSettlements.deemedPayment, ``DeemedSettlements.onAmalgamation,
            ``DeemedSettlements.onWindingUp, ``DeemedSettlements.preferredOnWindingUp, ``DeemedSettlements.Holding.specified,
            ``DeemedSettlements.Holding.parked, ``DeemedSettlements.Holding.settles, ``DeemedSettlements.Holding.settlement,
            ``DeemedSettlements.statuteBarred, ``DeemedSettlements.LaterPayment.b, ``DeemedSettlements.LaterPayment.deduction,
            ``DeemedSettlements.eighty_percent, ``DeemedSettlements.never_specified, ``DeemedSettlements.parking_forgiven,
            ``DeemedSettlements.later_le], uses := ["R137"] },
        { id := "R141", kind := .law, title := "The bump denial", citation := "ITA 88(1)(c)(iii)-(vi), (c.2)-(c.9)"
          statement := "On a winding-up after an acquisition of control, the subsidiary's property cannot be bumped if it is " ++
            "depreciable, distributed in a butterfly, acquired from non-arm's length persons in the series, or if, as part " ++
            "of the series, any distributed property (or property more than 10% of whose value comes from it, or whose " ++
            "value is primarily determined by it, other than money and specified consideration) goes to a former 10% " ++
            "shareholder of the subsidiary (alone, as a group, or through a corporation) who is not related to the parent. " ++
            "Proven: depreciable property is never bumped, no denial without an acquisition of control in the series, " ++
            "property going only to related persons is not denied, money is never substituted property, and voting " ++
            "shares are never a specified class."
          lean := [``BumpDenial.ShareClass.specified, ``BumpDenial.specifiedShareholder, ``BumpDenial.Person.specified,
            ``BumpDenial.Acquirer.taints, ``BumpDenial.SpecifiedKind.qualifies, ``BumpDenial.specifiedSubsidiary,
            ``BumpDenial.Acquisition.isSpecifiedProperty, ``BumpDenial.Acquisition.substituted, ``BumpDenial.denied,
            ``BumpDenial.ineligible, ``BumpDenial.eligible, ``BumpDenial.toWindingUp, ``BumpDenial.depreciable_ineligible,
            ``BumpDenial.no_control_no_denial, ``BumpDenial.specified_persons_ok, ``BumpDenial.money_not_substituted,
            ``BumpDenial.voting_not_specified], uses := ["R32"] },
        { id := "R142", kind := .law, title := "The dividend deduction from non-residents, and its denials", citation := "ITA 112(2)-(2.9)"
          statement := "A dividend from a non-resident corporation with a long-standing Canadian branch is deductible in the " ++
            "proportion of its taxable income earned in Canada. No intercorporate dividend deduction for a financial " ++
            "institution's term preferred shares, shares guaranteed by a financial institution (with exceptions for " ++
            "distress, grandfathered, listed issuer-guaranteed and intra-group shares), shares under a dividend rental " ++
            "arrangement, or collateralized shares in a series reducing tax on investment income. Proven: never more than " ++
            "the dividend, nothing under a dividend rental arrangement, distress shares outside the guarantee rule, no " ++
            "collateral denial without the tax reduction, and a full deduction from a payer earning all its income in Canada."
          lean := [``DividendDeductionDenial.NonResidentPayer.deduction, ``DividendDeductionDenial.Guarantee.excepted,
            ``DividendDeductionDenial.Guarantee.denies, ``DividendDeductionDenial.Collateral.denies, ``DividendDeductionDenial.gross,
            ``DividendDeductionDenial.denied, ``DividendDeductionDenial.deduction, ``DividendDeductionDenial.deduction_le,
            ``DividendDeductionDenial.rental_nil, ``DividendDeductionDenial.distress_excepted, ``DividendDeductionDenial.no_reduction,
            ``DividendDeductionDenial.all_in_canada] },
        { id := "R143", kind := .law, title := "A proprietor's off-calendar fiscal period", citation := "ITA 34.1; 249.1(1)-(7)"
          statement := "An individual's business must end its fiscal period by December 31 unless the individual (alone, or " ++
            "in a partnership of individuals) elects the alternative method; then each year includes, besides the income " ++
            "of the period ending in it, that income (less qualifying gains sheltered by 110.6) prorated for the days of the " ++
            "next period falling in the year, and deducts last year's such amount; a new business may designate up to the " ++
            "first period's prorated income; nothing is added in the year the business ends; and on death a short period " ++
            "may be added the same way. Proven: the addition is at most the prorated income, the additions cancel when " ++
            "income is steady, the ending year only deducts, and without the election the period ends in its calendar year."
          lean := [``OffCalendarFiscalPeriod.Taxpayer.alternative, ``OffCalendarFiscalPeriod.Taxpayer.mayEndIn,
            ``OffCalendarFiscalPeriod.Year.b, ``OffCalendarFiscalPeriod.Year.addition, ``OffCalendarFiscalPeriod.Year.businessIncome,
            ``OffCalendarFiscalPeriod.FirstYear.addition, ``OffCalendarFiscalPeriod.DeathYear.addition,
            ``OffCalendarFiscalPeriod.addition_le, ``OffCalendarFiscalPeriod.steady, ``OffCalendarFiscalPeriod.ending_year,
            ``OffCalendarFiscalPeriod.calendar] },
        { id := "R144", kind := .law, title := "The excessive interest and financing expenses limitation", citation := "ITA 18.2(1), (2), (4); 111(1)(a.1), (8); 257"
          statement := "A corporation that is not an excluded entity (a small CCPC, a group with $1 million or less of net " ++
            "interest expense, or a domestic group) deducts interest and financing expenses only up to 30% of its adjusted " ++
            "taxable income (EBITDA for tax purposes) plus its interest and financing revenues, capacity received from its " ++
            "group, and excess capacity of the three preceding years; the rest is carried forward and deducted in a later " ++
            "year with excess capacity. Proven: never more denied than the expenses, what is allowed and denied add up, " ++
            "an excluded entity is not limited, nothing is denied within capacity, and a small CCPC is excluded."
          lean := [``InterestLimitation.excluded, ``InterestLimitation.atiRaw, ``InterestLimitation.ati, ``InterestLimitation.permitted,
            ``InterestLimitation.absorbed, ``InterestLimitation.negativeAti, ``InterestLimitation.fTerm,
            ``InterestLimitation.carriedDeduction, ``InterestLimitation.denied, ``InterestLimitation.excessCapacity,
            ``InterestLimitation.cumulativeCapacity, ``InterestLimitation.allowed, ``InterestLimitation.denied_le,
            ``InterestLimitation.allowed_add, ``InterestLimitation.excluded_nil, ``InterestLimitation.within_capacity,
            ``InterestLimitation.small_ccpc] },
        { id := "R145", kind := .law, title := "Restricted farm losses", citation := "ITA 31; 111(1)(c), (8) \"farm loss\""
          statement := "A taxpayer whose chief source of income is not farming (alone or with a subordinate source) deducts " ++
            "only $2,500 of a farming loss plus half of the next $30,000, $17,500 at most (research deductions apart); the " ++
            "rest is a restricted farm loss, deductible only against farming income of the 20 preceding or 3 following " ++
            "years. Farming combined with processing its output is outside the rule. Proven: the cap never exceeds " ++
            "$17,500, allowed and restricted cover the loss, a farmer deducts it all, and a loss of $32,500 or more is " ++
            "allowed at $17,500."
          lean := [``RestrictedFarmLoss.applies, ``RestrictedFarmLoss.cap, ``RestrictedFarmLoss.allowed, ``RestrictedFarmLoss.restricted,
            ``RestrictedFarmLoss.carryDeduction, ``RestrictedFarmLoss.inWindow, ``RestrictedFarmLoss.cap_le,
            ``RestrictedFarmLoss.covers, ``RestrictedFarmLoss.full_farmer, ``RestrictedFarmLoss.large_loss] },
        { id := "R146", kind := .law, title := "A corporation's stub period accrual", citation := "ITA 34.2(1)-(10)"
          statement := "A corporation (not a professional corporation) with more than a 10% interest in a partnership whose " ++
            "fiscal period runs past the corporation's year end accrues the partnership income for the days of that period " ++
            "falling in its year, prorated from the periods ending in the year, less resource and other designations, and " ++
            "deducts it the next year, as income and capital gains in the same proportions; a new member may elect to accrue " ++
            "its first period the same way. Proven: never more than the prorated net income, the reversal gives back what " ++
            "was included, 10% is not significant, and a professional corporation includes nothing."
          lean := [``StubPeriodAccrual.significant, ``StubPeriodAccrual.Facts.a, ``StubPeriodAccrual.Facts.b,
            ``StubPeriodAccrual.accrual, ``StubPeriodAccrual.applies, ``StubPeriodAccrual.inclusion, ``StubPeriodAccrual.gainPart,
            ``StubPeriodAccrual.incomePart, ``StubPeriodAccrual.NewMember.inclusion, ``StubPeriodAccrual.reversal,
            ``StubPeriodAccrual.inclusion_le, ``StubPeriodAccrual.reversal_total, ``StubPeriodAccrual.ten_percent,
            ``StubPeriodAccrual.professional_nil] },
        { id := "R147", kind := .law, title := "Amalgamations: paid-up capital, options, obligations and triangular mergers", citation := "ITA 87(3), (3.1), (5)-(7), (9)"
          statement := "The new corporation's paid-up capital is ground to the predecessors' (added back as later deemed " ++
            "dividends make it up), unless identical classes are continued on election; options and bonds of a predecessor " ++
            "exchanged for the new corporation's roll over at cost (bonds only at the same maturity amount), and its debts " ++
            "continue as if issued by it; in a triangular merger the parent's shares count as the new corporation's, the " ++
            "parent's paid-up capital is ground the same way, and a parent owning all the new corporation's shares may bump " ++
            "their cost up to the new corporation's net tax cost beyond the predecessor shares' cost. Proven: the grind " ++
            "never exceeds a class's paid-up capital nor raises it, the exchanges give no gain, and the bump never exceeds " ++
            "the room."
          lean := [``AmalgamationShares.reduction, ``AmalgamationShares.addBack, ``AmalgamationShares.paidUpCapital,
            ``AmalgamationShares.Exchange.rolls, ``AmalgamationShares.Exchange.proceeds, ``AmalgamationShares.Exchange.newCost,
            ``AmalgamationShares.optionTCP, ``AmalgamationShares.afterG1, ``AmalgamationShares.Triangular.room,
            ``AmalgamationShares.bumps, ``AmalgamationShares.Triangular.costs, ``AmalgamationShares.reduction_le,
            ``AmalgamationShares.paidUpCapital_le, ``AmalgamationShares.no_gain, ``AmalgamationShares.bumps_le,
            ``AmalgamationShares.bump_total] },
        { id := "R148", kind := .law, title := "Valuing inventory", citation := "ITA 10"
          statement := "A business values its inventory at the end of the year at the lower of cost and fair market value " ++
            "(a professional's work in progress at what it is expected to bring in, supplies at replacement cost); an " ++
            "adventure in the nature of trade at cost, written down only before a loss restriction event; an artist may " ++
            "elect nil; derivatives are not inventory; and the opening inventory is last year's closing value. Proven: never " ++
            "above cost, a business never above value, an adventure at cost, derivatives nil, and a write-down raises the " ++
            "cost of sales."
          lean := [``Inventory.Item.fairMarketValue, ``Inventory.Item.valuation, ``Inventory.closing, ``Inventory.Item.costAfter,
            ``Inventory.costOfSales, ``Inventory.valuation_le_cost, ``Inventory.business_le_value, ``Inventory.adventure_at_cost,
            ``Inventory.derivative_nil, ``Inventory.writedown_deducted] },
        { id := "R149", kind := .law, title := "The low rate income pool", citation := "ITA 89(1) \"low rate income pool\", \"excessive eligible dividend designation\" (b), (c); 89(8)"
          statement := "A corporation that is not a CCPC keeps a pool of income taxed at low rates (its net tax cost when it " ++
            "ceased to be a CCPC, beyond paid-up capital, the capital dividend account and its general rate pool; " ++
            "non-eligible dividends received; and prior-year small business and investment income), reduced by " ++
            "non-eligible dividends paid; eligible dividends paid while the pool is positive are excessive to that extent. " ++
            "Proven: never more excessive than the dividend, nothing excessive with an empty pool, and all of it within a " ++
            "full pool."
          lean := [``LowRateIncomePool.Facts.d, ``LowRateIncomePool.Facts.e, ``LowRateIncomePool.pool, ``LowRateIncomePool.excessive,
            ``LowRateIncomePool.Ceasing.addition, ``LowRateIncomePool.excessive_le, ``LowRateIncomePool.empty_pool,
            ``LowRateIncomePool.full_pool] },
        { id := "R150", kind := .law, title := "Restrictive covenants", citation := "ITA 56.4"
          statement := "An amount received for a non-compete or similar restrictive covenant is income, unless no consideration " ++
            "is for it because it is integral to a sale (an employee's, or the vendor's for no separate proceeds), or, for " ++
            "an arm's length purchaser, it is employment income, an elected goodwill amount, or an elected addition to the " ++
            "proceeds of an eligible interest sold (unless it would otherwise be ordinary income); the purchaser treats it " ++
            "the same way. Proven: income is all or nothing of the amount, nothing when integral to the sale, no exception " ++
            "for a non-arm's length purchaser, and the (9) anti-avoidance rule."
          lean := [``RestrictiveCovenants.treatment, ``RestrictiveCovenants.inclusion, ``RestrictiveCovenants.purchaserTreatment,
            ``RestrictiveCovenants.inclusion_cases, ``RestrictiveCovenants.integral_nil, ``RestrictiveCovenants.related_purchaser,
            ``RestrictiveCovenants.anti_avoidance] },
        { id := "R151", kind := .law, title := "Inducements and assistance", citation := "ITA 12(1)(x), (2.2); 13(7.4); 53(2)(s), (2.1)"
          statement := "An inducement, reimbursement or assistance received in the course of a business (from a government, or " ++
            "a payer acting in its own business or interest) is income, unless the taxpayer elects to reduce the expense, " ++
            "the capital cost of depreciable property, or the adjusted cost base of other property it relates to (up to the " ++
            "amount, the cost, and not for property already disposed of; repayments add back). Proven: income, the " ++
            "reduction and the exclusions make up the amount, the reduction never exceeds the amount, without an election " ++
            "all is income, and nothing may be elected for property disposed of."
          lean := [``Inducements.maxElection, ``Inducements.reduction, ``Inducements.inclusion, ``Inducements.reducedCost,
            ``Inducements.split, ``Inducements.reduction_le, ``Inducements.no_election, ``Inducements.disposed_nil] },
        { id := "R152", kind := .law, title := "Terminal losses on transfers to affiliates", citation := "ITA 13(21.2)"
          statement := "Where depreciable property is transferred at a loss (below the lesser of its cost and its share of the " ++
            "class's UCC) and the transferor or an affiliated person owns it 30 days later, the transferor's proceeds are that " ++
            "lesser amount and the loss is kept as a deemed property of the class, still depreciated, until the property " ++
            "leaves the group (or another listed event); the transferee takes over the transferor's capital cost with the " ++
            "difference as allowance already taken; 85 and 97 do not apply. Proven: the proceeds and the suspended amount " ++
            "add up, a stranger's purchase suspends nothing, and the transferee's undepreciated amount is the value."
          lean := [``DepreciableLossTransfer.Facts.uccShare, ``DepreciableLossTransfer.Facts.b, ``DepreciableLossTransfer.applies,
            ``DepreciableLossTransfer.transferorProceeds, ``DepreciableLossTransfer.suspended,
            ``DepreciableLossTransfer.ownerCapitalCost, ``DepreciableLossTransfer.ownerDeemedAllowance,
            ``DepreciableLossTransfer.Release.happened, ``DepreciableLossTransfer.released, ``DepreciableLossTransfer.nothing_lost,
            ``DepreciableLossTransfer.stranger, ``DepreciableLossTransfer.owner_value] },
        { id := "R153", kind := .law, title := "The expenses of a personal services business", citation := "ITA 18(1)(p)"
          statement := "A corporation carrying on a personal services business deducts only the incorporated employee's pay and " ++
            "benefits, selling costs an employee could deduct, and legal costs of collecting fees. Proven: it loses exactly " ++
            "its other expenses, and an ordinary business loses nothing."
          lean := [``PersonalServicesExpenses.Expenses.total, ``PersonalServicesExpenses.deduction, ``PersonalServicesExpenses.denied,
            ``PersonalServicesExpenses.psb_denied, ``PersonalServicesExpenses.ordinary_nil], uses := ["R136"] },
        { id := "R154", kind := .law, title := "Dispositions below value to use another's deductions", citation := "ITA 69(11)-(13)"
          statement := "Property disposed of below value in a series one of whose main purposes is to use an unaffiliated " ++
            "person's deductions or exemption on a later disposition within three years is deemed disposed of at value; on " ++
            "an amalgamation, property is tested at its cost amount. Proven: the rule only raises proceeds, and without a " ++
            "later disposition within three years the proceeds stand."
          lean := [``ShelteredDisposition.withinThreeYears, ``ShelteredDisposition.applies, ``ShelteredDisposition.deemedProceeds,
            ``ShelteredDisposition.amalgamationProceeds, ``ShelteredDisposition.deemed_ge, ``ShelteredDisposition.late] },
        { id := "R155", kind := .law, title := "Conditions on the dividend refund, and associated corporations' payments", citation := "ITA 129(1)-(1.2), (4.1), (4.2), (6)"
          statement := "The dividend refund is made only on a return filed within three years, for dividends paid while private, " ++
            "not counting dividends to a bankrupt controlling corporation or on shares acquired mainly to get a refund; " ++
            "losses claimed against Part IV tax come off the non-eligible part first; and interest or rent an associated " ++
            "corporation deducts against its active business income is the recipient's active business income, not " ++
            "investment income. Proven: no refund on a late return, a refund-purpose dividend does not count, losses " ++
            "within the non-eligible tax leave the eligible part whole, and the associated payment splits exactly."
          lean := [``DividendRefundRules.Paid.counts, ``DividendRefundRules.counted, ``DividendRefundRules.refund,
            ``DividendRefundRules.eligiblePartIV, ``DividendRefundRules.AssociatedPayment.activeIncome,
            ``DividendRefundRules.AssociatedPayment.propertyIncome, ``DividendRefundRules.late_nil,
            ``DividendRefundRules.purpose_excluded, ``DividendRefundRules.losses_absorbed, ``DividendRefundRules.split],
          uses := ["R45"] },
        { id := "R156", kind := .law, title := "The tax on taxable preferred share dividends", citation := "ITA 191.1; 191.2; 110(1)(k)"
          statement := "A taxable Canadian corporation paying dividends on taxable preferred shares beyond a $500,000 allowance " ++
            "(ground by last year's such dividends over $1 million, shared among associated corporations) pays 40% on " ++
            "short-term preferred shares and elected classes, and 25% on others, and deducts 3.5 times that tax in computing " ++
            "taxable income. Proven: the allowance is at most $500,000, dividends within it bear no tax, and the deduction " ++
            "after 2011 is 3.5 times the tax."
          lean := [``PreferredShareTax.baseAllowance, ``PreferredShareTax.allowance, ``PreferredShareTax.shortTermRate,
            ``PreferredShareTax.tax, ``PreferredShareTax.multiplierTenths, ``PreferredShareTax.deduction,
            ``PreferredShareTax.base_le, ``PreferredShareTax.within_allowance, ``PreferredShareTax.deduction_after_2011] },
        { id := "R157", kind := .law, title := "Part IV.1, and the tax on personal services business income", citation := "ITA 187.2; 187.3(1); 123.5"
          statement := "A corporation receiving deductible dividends on taxable preferred shares (unless the payer elected, or " ++
            "the dividend is excepted) pays 10% of them, as does a restricted financial institution on taxable RFI shares; " ++
            "a corporation's personal services business income bears 5% more Part I tax. Proven: never more than 10% of " ++
            "the dividend, and nothing on an elected class."
          lean := [``PartIV1.Received.tax, ``PartIV1.tax, ``PartIV1.rfiTax, ``PartIV1.psbTax, ``PartIV1.tax_le, ``PartIV1.elected_nil],
          uses := ["R156"] },
        { id := "R158", kind := .law, title := "When the parent last acquired control, for the bump", citation := "ITA 88(1)(d.1)-(d.3)"
          statement := "Control acquired from a non-arm's length vendor is deemed acquired when the vendor (or its own related " ++
            "vendor) last acquired it; control acquired on a death is acquired afresh just after the death; and an 88(1) " ++
            "winding-up gives no 84(2) dividend. Proven: an arm's length acquisition is its own time, a death starts " ++
            "afresh, and the deemed time is never later than the actual one."
          lean := [``ControlTime.deemedTime, ``ControlTime.lastAcquired, ``ControlTime.windingUpDividend, ``ControlTime.arms_length,
            ``ControlTime.death, ``ControlTime.not_later], uses := ["R32"] },
        { id := "R159", kind := .law, title := "Additions to the general rate income pool", citation := "ITA 89(4)-(6)"
          statement := "A corporation becoming a CCPC adds its net tax cost beyond paid-up capital, reserves, the capital " ++
            "dividend account and its low rate income pool; a CCPC formed on an amalgamation, or a CCPC parent on a " ++
            "winding-up, adds each predecessor's pool (less last year's eligible dividends not designated excessive) or, " ++
            "for a non-CCPC, the same net amount. Proven: a non-CCPC's addition is never negative nor more than its assets " ++
            "and unused losses, and a CCPC predecessor without eligible dividends brings its pool whole."
          lean := [``GripAdditions.NetWorth.addition, ``GripAdditions.Predecessor.addition, ``GripAdditions.total,
            ``GripAdditions.other_le, ``GripAdditions.ccpc_whole], uses := ["R47"] },
        { id := "R160", kind := .law, title := "Qualified small business corporation shares", citation := "ITA 110.6(1) \"qualified small business corporation share\"; 248(1) \"small business corporation\""
          statement := "A share qualifies for the capital gains deduction if, when sold, its corporation is a small business " ++
            "corporation (90% of its value in active business assets in Canada or connected small business corporations), " ++
            "it was held only by the individual or related persons for 24 months, and throughout that time more than 50% " ++
            "of the corporation's value was in active business assets or in shares and debt of connected CCPCs that meet the " ++
            "same test (and were held by related persons), those connected corporations having to meet 90% wherever a " ++
            "corporation in the chain is below 90%. Proven: a share of a corporation that is not now a small business " ++
            "corporation, or held by a stranger within the 24 months, never qualifies."
          lean := [``QualifiedShares.Corp.total, ``QualifiedShares.sbc, ``QualifiedShares.qualifying, ``QualifiedShares.meets,
            ``QualifiedShares.assetTest, ``QualifiedShares.qualifies, ``QualifiedShares.needs_sbc, ``QualifiedShares.needs_related] },
        { id := "R161", kind := .law, title := "When the capital gains deduction is denied", citation := "ITA 110.6(6)-(9), (11)"
          statement := "The capital gains deduction is denied for a gain not reported (knowingly or by gross negligence), from " ++
            "a series including a butterfly dividend or an undervalue transfer into a corporation or partnership, " ++
            "attributable to withheld dividends (below 90% of the expected return), or allocated disproportionately by a " ++
            "partnership, trust or investment corporation. Proven: never more than computed, and the computed amount when " ++
            "no denial applies."
          lean := [``DeductionDenials.denial, ``DeductionDenials.allowed, ``DeductionDenials.belowNinety,
            ``DeductionDenials.allowed_le, ``DeductionDenials.none_applies] },
        { id := "R162", kind := .law, title := "The additional capital gains deduction for 2024", citation := "ITA 110.6(2.2), (2.3)"
          statement := "In 2024, an individual resident all year who, after June 24, disposed of qualified small business " ++
            "shares or farm or fishing property, and claimed the regular deduction in full, may deduct up to $116,582 more, " ++
            "within what is left of the cumulative and annual gains limits and the qualifying gains after June 24. Proven: " ++
            "never more than $116,582, and nothing without the regular deduction claimed in full."
          lean := [``Additional2024.cap, ``Additional2024.limit, ``Additional2024.limit_le_cap, ``Additional2024.needs_maximum] },
        { id := "R163", kind := .law, title := "Partnership allocations, retired partners and limited partners", citation := "ITA 103; 96(1.1), (2.4), (2.5)"
          statement := "A partnership's agreed sharing is replaced by a reasonable one where its principal reason is to reduce " ++
            "tax, or where non-arm's length members' shares are unreasonable for their capital and work; a retired partner " ++
            "allocated income is taxed as a member; and a member is a limited partner where its liability is limited, it is " ++
            "protected against loss, or it exists or arranges to avoid the rule, unless its interest is exempt. Proven: the " ++
            "agreement stands without either test, a tax-motivated agreement gives reasonable shares, arm's length members " ++
            "are outside 103(1.1), and an exempt interest is never a limited partner's."
          lean := [``PartnershipAllocations.allocated, ``PartnershipAllocations.retiredInclusion, ``PartnershipAllocations.MemberFacts.limitedPartner,
            ``PartnershipAllocations.agreement_stands, ``PartnershipAllocations.tax_motivated, ``PartnershipAllocations.arms_length_member,
            ``PartnershipAllocations.exempt_not_limited] },
        { id := "R164", kind := .law, title := "Intergenerational business transfers", citation := "ITA 84.1(2)(e), (2.3)-(2.32); 40(1.1), (1.2); 152(4)(b.9); 160(1.5)"
          statement := "A sale of qualified small business or family farm or fishing corporation shares to a corporation " ++
            "controlled by adult children is at arm's length, outside 84.1(1), where the parent gives up control (for an " ++
            "immediate transfer, in any manner whatever), majority and then common ownership, the children keep control, " ++
            "engagement and the active business for 36 months (or, for a gradual transfer, until the later of 60 months and " ++
            "a final sale within 10 years that leaves at most 50% or 30% of the value), management passes, and all elect. " ++
            "Proven: other shares and minor children never qualify, common shares kept beyond 36 months defeat it, a " ++
            "gradual transfer tests only de jure control, a qualifying transfer leaves no 84.1 dividend and takes the " ++
            "ten-year reserve, which ends after nine years, and the joint liability is at most the tax."
          lean := [``IntergenerationalTransfer.qualifies, ``IntergenerationalTransfer.conditions, ``IntergenerationalTransfer.deemedShares,
            ``IntergenerationalTransfer.toChild, ``IntergenerationalTransfer.extraReassessmentYears, ``IntergenerationalTransfer.jointLiability,
            ``IntergenerationalTransfer.gradual_de_jure, ``IntergenerationalTransfer.other_shares, ``IntergenerationalTransfer.minor_child,
            ``IntergenerationalTransfer.kept_common, ``IntergenerationalTransfer.outside_84_1, ``IntergenerationalTransfer.ten_year,
            ``IntergenerationalTransfer.jointLiability_le, ``CapitalGains.reserveLimit_after_nine], uses := ["R8", "R18"] },
        { id := "R165", kind := .law, title := "The group ratio", citation := "ITA 18.21; 18.2(1) \"excess capacity\" (a), 18.2(2) B"
          statement := "A consolidated group's ratio is 1.1 times its net interest expense (less that with specified " ++
            "non-members) over its adjusted net book income (net income, tax, interest and depreciation added back); its " ++
            "Canadian members may jointly elect to allocate, in all, up to the least of the ratio times their adjusted " ++
            "taxable incomes, the group net interest expense, and their adjusted taxable incomes before section 257; each " ++
            "allocation then replaces the fixed-ratio amount, and the member has no excess capacity. Proven: a nil book " ++
            "income gives a nil ratio, an effective election allocates no more than the net interest expense or the " ++
            "incomes, unaudited statements give no election, and interest to a specified non-member is left out."
          lean := [``GroupRatio.Statements.netInterestExpense, ``GroupRatio.Statements.adjustedNetBookIncome, ``GroupRatio.Statements.times,
            ``GroupRatio.Election.limit, ``GroupRatio.Election.valid, ``GroupRatio.Election.apply, ``GroupRatio.nil_book,
            ``GroupRatio.total_le_net, ``GroupRatio.total_le_ati, ``GroupRatio.unaudited, ``GroupRatio.non_member, ``GroupRatio.applied,
            ``InterestLimitation.group_no_capacity], uses := ["R144"] },
        { id := "R166", kind := .law, title := "Scientific research and experimental development", citation := "ITA 37(1); 127(5), (9), (10.1)-(10.32), (10.6); 127.1"
          statement := "SR&ED expenditures form a pool, less assistance and credits used, deductible as claimed and carried " ++
            "forward; the pool earns a 15% credit, and a CCPC or eligible Canadian public corporation 20% more on up to its " ++
            "expenditure limit ($6 million, phased out between $15 and $75 million of taxable capital or revenue, nil for an " ++
            "associated CCPC without an agreement); the credit reduces tax, and is refunded: for a qualifying corporation, " ++
            "the enhanced credit on current expenditures in full and 40% of the rest; for other CCPCs and eligible public " ++
            "corporations, the enhanced credit on current expenditures in full and 40% of it on capital ones. Proven: the " ++
            "deduction is within the pool and the claim, the limit is full to $15 million and gone at $75 million, an " ++
            "associated CCPC without an allocation has none, the extra 20% never exceeds 20% of the limit, other " ++
            "corporations earn only 15%, the refund is within the designation, and the deduction within the tax."
          lean := [``ScientificResearch.Pool.balance, ``ScientificResearch.Pool.deduction, ``ScientificResearch.Corporation.expenditureLimit,
            ``ScientificResearch.Corporation.qualifying, ``ScientificResearch.credit, ``ScientificResearch.refundable, ``ScientificResearch.refund,
            ``ScientificResearch.deductible, ``ScientificResearch.deduction_le, ``ScientificResearch.full_limit, ``ScientificResearch.no_limit,
            ``ScientificResearch.associated_nil, ``ScientificResearch.enhanced_le, ``ScientificResearch.other_basic,
            ``ScientificResearch.refund_le, ``ScientificResearch.deductible_le] },
        { id := "R167", kind := .law, title := "The cash method for farming and fishing", citation := "ITA 28"
          statement := "A farming or fishing business may be taxed on what it receives less what it pays, with capital cost " ++
            "allowance; a farmer must add back the lesser of its loss and the value of its purchased inventory, and may add " ++
            "up to the rest of its inventory's value, both deducted the next year; purchased inventory is valued at the " ++
            "lesser of cash cost and value, and a specified animal as designated between 70% (more in a short year) and its " ++
            "cash cost. Proven: enough purchased inventory wipes out the loss, the mandatory adjustment never creates income, " ++
            "the optional one stays within its limits, there are no adjustments in the year of death or for fishing, and " ++
            "inventory is never valued over cost."
          lean := [``CashMethod.Year.income, ``CashMethod.Year.mandatory, ``CashMethod.Year.optional, ``CashMethod.Item.value,
            ``CashMethod.pct365, ``CashMethod.jointMayUse, ``CashMethod.no_loss, ``CashMethod.mandatory_le_loss, ``CashMethod.optional_le,
            ``CashMethod.death, ``CashMethod.fishing, ``CashMethod.animal_le_cost, ``CashMethod.ordinary_le] },
        { id := "R168", kind := .law, title := "The manufacturing and processing profits deduction", citation := "ITA 125.1; 123.4(1) \"full rate taxable income\" (a)(i), (ii); ITR 5200-5202"
          statement := "A corporation's Canadian manufacturing and processing profits are its adjusted business income times " ++
            "its grossed-up manufacturing capital and labour costs over its total capital and labour costs (all of it for a " ++
            "small manufacturer, none where under 10% of revenue is from manufacturing); it deducts 13% of the lesser of " ++
            "those profits and its taxable income, each less what the small business deduction covers (and the foreign " ++
            "credits and investment income), and that base comes out of full rate taxable income. Proven: the profits never " ++
            "exceed adjusted business income, nothing qualifies under 10%, profits within the small business deduction get " ++
            "none, the deduction is at most 13% of taxable income, and the tax is unchanged: the profits stay at 15%."
          lean := [``ManufacturingProcessing.costOfCapital, ``ManufacturingProcessing.mpCapital, ``ManufacturingProcessing.mpLabour,
            ``ManufacturingProcessing.profits, ``ManufacturingProcessing.base, ``ManufacturingProcessing.deduction,
            ``ManufacturingProcessing.profits_le, ``ManufacturingProcessing.under_ten, ``ManufacturingProcessing.within_sbd,
            ``ManufacturingProcessing.deduction_le, ``ManufacturingProcessing.same_tax], uses := ["R44"] },
        { id := "R169", kind := .law, title := "The Canadian resource expense pools", citation := "ITA 66.1(1)-(3), (6); 66.2(1), (2), (5); 66.4(1), (2), (5)"
          statement := "Exploration, development and oil and gas property expenses are pooled, less assistance, proceeds and " ++
            "amounts deducted; the exploration pool is deductible in full (for a principal-business corporation, up to its " ++
            "income less intercorporate dividends), the development pool at 30% and the oil and gas property pool at 10%, " ++
            "each after share inventory income and with a bonus for accelerated expenses of the year; a negative oil and gas " ++
            "pool reduces the development pool, and a negative exploration or development pool is income. Proven: a pool is " ++
            "never both positive and negative, the exploration deduction never exceeds the pool and is all of it for others, " ++
            "the plain rates are 10% and 30%, and the cascade."
          lean := [``ResourcePools.Pool.balance, ``ResourcePools.Pool.negative, ``ResourcePools.Pool.bonus, ``ResourcePools.ceeLimit,
            ``ResourcePools.cdeLimit, ``ResourcePools.cogpeLimit, ``ResourcePools.inclusion, ``ResourcePools.not_both,
            ``ResourcePools.cee_whole, ``ResourcePools.cee_le, ``ResourcePools.cogpe_ten, ``ResourcePools.cascade,
            ``ResourcePools.cde_thirty] },
        { id := "R170", kind := .law, title := "Flow-through shares", citation := "ITA 66(12.6)-(12.62), (12.66), (12.67), (12.71), (12.73); 211.91"
          statement := "A corporation may renounce to a flow-through share investor its exploration (or development) expenses " ++
            "of the 24 months after the agreement, less assistance and excluded expenses, up to the consideration for the " ++
            "share and its pool; the investor incurs them and the corporation never did; an excess is reduced. Under the " ++
            "look-back, expenses of the next year are deemed incurred at the end of this one, and Part XII.6 charges monthly " ++
            "interest (and 10% in December) on what is not yet spent. Proven: never more than the consideration, the pool " ++
            "moves from the corporation to the investor, the reduced and excess amounts add up, and once spent there is no tax."
          lean := [``FlowThroughShares.Renunciation.cap, ``FlowThroughShares.Renunciation.renounced, ``FlowThroughShares.Renunciation.excess,
            ``FlowThroughShares.Renunciation.poolAfter, ``FlowThroughShares.LookBack.applies, ``FlowThroughShares.monthTax,
            ``FlowThroughShares.tax, ``FlowThroughShares.renounced_le_consideration, ``FlowThroughShares.conserved,
            ``FlowThroughShares.excess_add, ``FlowThroughShares.spent_no_tax], uses := ["R169"] },
        { id := "R171", kind := .law, title := "Amounts owed by non-residents", citation := "ITA 17(1)-(9), (15)"
          statement := "A Canadian corporation owed an amount by a non-resident for more than a year, without interest at a " ++
            "reasonable rate in income, includes interest at the prescribed rate less what it did include; a debt to someone " ++
            "else is deemed owed to it where reasonably attributable to its loan or transfer (not an exempt one, nor between " ++
            "controlled foreign affiliates or at arm's length); not on what bore Part XIII tax, a controlled foreign " ++
            "affiliate's active business debt, or an arm's length trade debt. Proven: reasonable interest leaves nothing, the " ++
            "inclusion never exceeds the prescribed-rate interest, trade debts and debts of a year or less are outside, an " ++
            "active business debt is outside, and debts between controlled foreign affiliates are not deemed owed."
          lean := [``NonResidentDebt.interest, ``NonResidentDebt.applies, ``NonResidentDebt.inclusion, ``NonResidentDebt.Indirect.deemed,
            ``NonResidentDebt.share, ``NonResidentDebt.reasonable_none, ``NonResidentDebt.inclusion_le, ``NonResidentDebt.trade_debt,
            ``NonResidentDebt.within_a_year, ``NonResidentDebt.active_business, ``NonResidentDebt.between_cfas] },
        { id := "R172", kind := .law, title := "Foreign affiliate dumping", citation := "ITA 212.3(1)-(3), (7), (16), (18); 212(2)"
          statement := "A Canadian corporation controlled by a non-resident that invests in a foreign affiliate is deemed to " ++
            "pay its parents a dividend of the investment, shared by their shareholdings and subject to Part XIII tax, and " ++
            "its paid-up capital from the investment is ground; the dividend is reduced by paid-up capital funded at arm's " ++
            "length and then by the parents' (cross-border) paid-up capital, which is ground instead, unless the form is late; " ++
            "not where the business is more closely connected to Canada, nor on listed reorganizations. Proven: the dividend " ++
            "never exceeds the investment, dividend and reductions add up to it, enough cross-border paid-up capital leaves " ++
            "none, the closely connected exception, and a minority owner without risk transfer is not caught."
          lean := [``ForeignAffiliateDumping.applies, ``ForeignAffiliateDumping.base, ``ForeignAffiliateDumping.totalDividend,
            ``ForeignAffiliateDumping.dividendTo, ``ForeignAffiliateDumping.withholding, ``ForeignAffiliateDumping.pucGrind,
            ``ForeignAffiliateDumping.total_le, ``ForeignAffiliateDumping.base_add_reductions, ``ForeignAffiliateDumping.covered,
            ``ForeignAffiliateDumping.connected, ``ForeignAffiliateDumping.minority] },
        { id := "R173", kind := .law, title := "Foreign accrual property income and foreign affiliate dividends", citation := "ITA 95(1) \"foreign accrual property income\", \"relevant tax factor\"; 91(1), (4), (5); 92(1); 113(1)"
          statement := "A controlled foreign affiliate's passive income and gains, less its losses (capital losses only " ++
            "against gains, with carried losses and the 80(13) carryover), are included in its Canadian shareholder's income " ++
            "by participating percentage, less the foreign tax grossed up by the relevant tax factor (4, or 1.9), and adjust " ++
            "the share's cost; a dividend is deductible from exempt and pre-acquisition surplus in full, from hybrid surplus " ++
            "half plus the grossed-up tax, and from taxable surplus as far as the grossed-up foreign and withholding taxes go. " ++
            "Proven: the 91(4) deduction never exceeds the inclusion, capital losses only offset gains, 25% foreign tax " ++
            "leaves nothing for a general corporation, exempt surplus is wholly deductible, and the taxable surplus " ++
            "deductions never exceed that part."
          lean := [``ForeignAccrualPropertyIncome.Affiliate.fapi, ``ForeignAccrualPropertyIncome.Affiliate.g, ``ForeignAccrualPropertyIncome.inclusion,
            ``ForeignAccrualPropertyIncome.foreignTaxDeduction, ``ForeignAccrualPropertyIncome.adjustedCostBase,
            ``ForeignAccrualPropertyIncome.Dividend.deduction, ``ForeignAccrualPropertyIncome.Dividend.previouslyTaxed,
            ``ForeignAccrualPropertyIncome.deduction_le, ``ForeignAccrualPropertyIncome.e_le, ``ForeignAccrualPropertyIncome.quarter_taxed,
            ``ForeignAccrualPropertyIncome.exempt_whole, ``ForeignAccrualPropertyIncome.taxable_le] },
        { id := "R174", kind := .law, title := "Foreign tax credits", citation := "ITA 126(1), (2), (2.1), (2.3), (7)"
          statement := "Foreign non-business-income tax is credited up to the Canadian tax on the income from that country; " ++
            "foreign business-income tax, with unused credits of the 10 preceding and 3 following years, up to the Canadian " ++
            "tax on the business income there and the tax left after the non-business credit, this year's tax first, then the " ++
            "oldest; the rest is carried. Proven: the non-business credit is within the tax paid and the limit, the limit within " ++
            "the tax, the business credit within the tax left, this year's tax is split between used and carried, and " ++
            "claiming nothing leaves the carried credits."
          lean := [``ForeignTaxCredit.nonBusinessLimit, ``ForeignTaxCredit.nonBusinessCredit, ``ForeignTaxCredit.businessLimit,
            ``ForeignTaxCredit.businessCredit, ``ForeignTaxCredit.unusedThisYear, ``ForeignTaxCredit.unusedAfter,
            ``ForeignTaxCredit.nonBusiness_le, ``ForeignTaxCredit.limit_le_tax, ``ForeignTaxCredit.business_le,
            ``ForeignTaxCredit.current_split, ``ForeignTaxCredit.consume_zero] },
        { id := "R175", kind := .law, title := "Transfer pricing", citation := "ITA 247(1), (2)-(2.02), (3), (4), (10), (12), (13)"
          statement := "Transactions with non-arm's length non-residents are adjusted to arm's length conditions; the capital " ++
            "(half for non-depreciable property) and income adjustments, less those (and their setoffs) on transactions with " ++
            "documented reasonable efforts, bear a 10% penalty where they exceed the lesser of 10% of gross revenue and $10 " ++
            "million; downward adjustments need the Minister's approval; and the adjustments are a deemed dividend to the " ++
            "non-resident for Part XIII, less amounts repatriated. Proven: within the threshold no penalty, the penalty is at " ++
            "most 10% of the adjustments, undocumented efforts protect nothing, and the threshold is at most $10 million."
          lean := [``TransferPricing.adjustments, ``TransferPricing.setoffs, ``TransferPricing.netAdjustment, ``TransferPricing.threshold,
            ``TransferPricing.penalty, ``TransferPricing.deemedDividend, ``TransferPricing.withholding, ``TransferPricing.within_threshold,
            ``TransferPricing.penalty_le, ``TransferPricing.undocumented, ``TransferPricing.threshold_le] },
        { id := "R176", kind := .law, title := "Inadequate consideration", citation := "ITA 69(1), (1.1), (1.2), (4), (5)"
          statement := "Between persons not at arm's length, a sale below value gives the vendor proceeds at value while the " ++
            "purchaser keeps its lower cost, and a purchase above value gives the purchaser a cost at value while the vendor " ++
            "keeps its higher proceeds; gifts and inheritances are at value both ways (a 70(3) right or thing at the " ++
            "deceased's undeducted cost); a sale subject to an underpriced lease to a related person is at the value without " ++
            "the lease; and a corporation's property appropriated to a shareholder is disposed of at value. Proven: the " ++
            "one-sided results below and above value, the price stands at arm's length, gifts match, and on a winding-up the " ++
            "corporation's proceeds equal the shareholder's cost."
          lean := [``InadequateConsideration.proceeds, ``InadequateConsideration.cost, ``InadequateConsideration.mismatch,
            ``InadequateConsideration.appropriation, ``InadequateConsideration.below_value, ``InadequateConsideration.above_value,
            ``InadequateConsideration.arms_length, ``InadequateConsideration.gift, ``InadequateConsideration.winding_up] },
        { id := "R177", kind := .law, title := "The general anti-avoidance rule", citation := "ITA 245(1)-(5.2)"
          statement := "A transaction yielding a tax benefit is an avoidance transaction unless obtaining it was not a main " ++
            "purpose; if it may reasonably be considered a misuse of the provisions or an abuse having regard to them as a " ++
            "whole (significant lack of economic substance tending to show it), the benefit is denied; and an undisclosed one " ++
            "bears a penalty of 25% of the extra tax, less any gross negligence penalty, unless reliance on guidance or " ++
            "decisions made it reasonable to think the rule would not apply. Proven: no benefit, no avoidance transaction; no " ++
            "misuse or abuse, nothing denied; disclosure, no penalty; and the penalty is at most 25%."
          lean := [``GeneralAntiAvoidance.avoidance, ``GeneralAntiAvoidance.applies, ``GeneralAntiAvoidance.denied,
            ``GeneralAntiAvoidance.substanceFactors, ``GeneralAntiAvoidance.penalty, ``GeneralAntiAvoidance.no_benefit,
            ``GeneralAntiAvoidance.no_abuse, ``GeneralAntiAvoidance.disclosed_none, ``GeneralAntiAvoidance.penalty_le] },
        { id := "R178", kind := .law, title := "The branch tax", citation := "ITA 219(1)-(3)"
          statement := "A non-resident corporation pays 25% (or a treaty rate, after any treaty exemption) of its taxable " ++
            "income earned in Canada, with its intercorporate dividends, net gains on Canadian real and resource property and " ++
            "last year's investment allowance added back, less its Canadian taxes, non-deductible interest and penalties, " ++
            "this year's investment allowance and transfers to related Canadian corporations for shares; transportation, " ++
            "communications and iron ore companies are exempt. Proven: exemption, the allowance within the prescribed " ++
            "amount and added back the next year, and at most a quarter of the additions."
          lean := [``BranchTax.allowance, ``BranchTax.taxesDeducted, ``BranchTax.transferDeduction, ``BranchTax.additions,
            ``BranchTax.deductions, ``BranchTax.base, ``BranchTax.tax, ``BranchTax.exempt_none, ``BranchTax.allowance_le,
            ``BranchTax.allowance_returns, ``BranchTax.tax_le] },
        { id := "R179", kind := .law, title := "Back-to-back shareholder loans, and the 15(2) exceptions", citation := "ITA 15(2.16)-(2.192), (2.2)-(2.4)"
          statement := "A shareholder debt funded through an intermediary by an ultimate funder (one whose own loan would be " ++
            "caught) is deemed a loan from it, in proportion to its funding of the lesser of the debt and the total funding, " ++
            "less what was already deemed; when the debt or funding falls, the excess is deemed repaid. 15(2) does not apply " ++
            "between non-residents, to ordinary-course debts and loans of a genuine lending business, or to employee loans " ++
            "made because of employment, with bona fide repayment terms. Proven: the share is within the debt, a funder never " ++
            "has a deemed loan and repayment at once, the net deemed loans cover its share, and the non-resident exception."
          lean := [``BackToBackLoans.applies, ``BackToBackLoans.position, ``BackToBackLoans.deemedLoan, ``BackToBackLoans.deemedRepayment,
            ``BackToBackLoans.Exception.applies, ``BackToBackLoans.a_le, ``BackToBackLoans.position_le, ``BackToBackLoans.not_both,
            ``BackToBackLoans.covered, ``BackToBackLoans.non_residents], uses := ["R46"] },
        { id := "R180", kind := .law, title := "Assistance and investment tax credits on depreciable property", citation := "ITA 13(7.1), (7.2); 12(1)(t)"
          statement := "Government assistance and section 80 reductions reduce a depreciable property's capital cost (repayments " ++
            "restore it); an investment tax credit claimed on it does so only from the following year, and a credit that " ++
            "reduces no cost, pool or balance is income instead. Proven: the cost never exceeds cost plus repayments, the " ++
            "credit waits a year, repaying all the assistance restores the cost, and a credit that reduced a cost is never " ++
            "also income."
          lean := [``GovernmentAssistance.Property.cost, ``GovernmentAssistance.partnershipShare, ``GovernmentAssistance.creditInclusion,
            ``GovernmentAssistance.cost_le, ``GovernmentAssistance.credit_waits, ``GovernmentAssistance.repaid_restores,
            ``GovernmentAssistance.no_double], uses := ["R96", "R166"] },
        { id := "R181", kind := .law, title := "Disposing of foreign affiliate shares", citation := "ITA 93(1), (2), (2.01)"
          statement := "A Canadian corporation may elect to treat part of its gain on a foreign affiliate's shares, up to the " ++
            "gain, as a dividend instead of proceeds, deductible under 113(1) by the surplus it comes from; a loss on such " ++
            "shares is reduced by the exempt dividends received on them, unless matched by currency hedge gains. Proven: the " ++
            "elected amount and the gain left add up to the gain, electing it all from exempt surplus leaves nothing taxable, " ++
            "and the loss is never increased."
          lean := [``AffiliateShareDisposition.Election.elected, ``AffiliateShareDisposition.Election.gainAfter,
            ``AffiliateShareDisposition.Election.deduction, ``AffiliateShareDisposition.Election.taxableDividend,
            ``AffiliateShareDisposition.lossAfter, ``AffiliateShareDisposition.split, ``AffiliateShareDisposition.exempt_surplus,
            ``AffiliateShareDisposition.loss_le], uses := ["R173"] },
        { id := "R182", kind := .law, title := "Mandatory disclosure", citation := "ITA 237.3; 237.4(12)-(14); 237.5"
          statement := "An avoidance transaction with a contingent fee, confidential protection or contractual protection is " ++
            "reportable, and a designated one notifiable; failing to report costs a taxpayer $2,000 a week (a large " ++
            "corporation) or $500, up to the greater of $100,000 or $25,000 and a quarter of the benefit, and an advisor its " ++
            "fees, $10,000 and $1,000 a day up to $100,000; unreported and unpaid, GAAR applies without the misuse or abuse " ++
            "test. A large corporation must report uncertain tax treatments, at $2,000 a week up to $100,000 each. Proven: the " ++
            "large corporation cap, due diligence, the advisor's daily cap, GAAR without abuse, and the uncertain treatment cap."
          lean := [``MandatoryDisclosure.Hallmarks.reportable, ``MandatoryDisclosure.taxpayerPenalty, ``MandatoryDisclosure.advisorPenalty,
            ``MandatoryDisclosure.penalty, ``MandatoryDisclosure.withoutAbuseTest, ``MandatoryDisclosure.reportingCorporation,
            ``MandatoryDisclosure.uncertainPenalty, ``MandatoryDisclosure.large_cap, ``MandatoryDisclosure.diligent,
            ``MandatoryDisclosure.advisor_le, ``MandatoryDisclosure.no_abuse_test, ``MandatoryDisclosure.uncertain_le], uses := ["R177"] },
        { id := "R183", kind := .law, title := "A foreign affiliate's active and passive income", citation := "ITA 95(1) \"active business\", \"investment business\"; 95(2)(a)"
          statement := "A foreign affiliate's business whose principal purpose is income from property is an investment " ++
            "business, and its income passive, unless it is a regulated financial business or a listed activity carried on " ++
            "by the affiliate with more than five full-time employees; and income from property that is directly related to, " ++
            "or paid out of the deductible expenses of, a related affiliate's active business is active. Proven: each item " ++
            "splits into active and passive parts, six employees make it active and five do not, and interest wholly " ++
            "deductible against a sister affiliate's active earnings is active."
          lean := [``AffiliateIncomeCharacter.Item.investmentBusiness, ``AffiliateIncomeCharacter.Item.active,
            ``AffiliateIncomeCharacter.Item.passive, ``AffiliateIncomeCharacter.active, ``AffiliateIncomeCharacter.passive,
            ``AffiliateIncomeCharacter.split, ``AffiliateIncomeCharacter.six_employees, ``AffiliateIncomeCharacter.five_employees,
            ``AffiliateIncomeCharacter.recharacterized], uses := ["R173"] },
        { id := "R184", kind := .law, title := "Share-for-share exchanges", citation := "ITA 85.1(1)-(4)"
          statement := "A vendor exchanging shares of a taxable Canadian corporation solely for treasury shares of a Canadian " ++
            "corporation it deals with at arm's length, and does not control after, rolls over at its adjusted cost base " ++
            "unless it reports the gain; the purchaser's cost is the lesser of value and paid-up capital, and its new paid-up " ++
            "capital is ground to the exchanged shares'. Foreign affiliate shares transferred to another affiliate roll over " ++
            "at cost less any boot. Proven: the rollover leaves no gain and carries the cost, the purchaser's cost is within " ++
            "the paid-up capital, the paid-up capital after the grind is within the exchanged shares', and control excludes it."
          lean := [``ShareForShare.Exchange.applies, ``ShareForShare.Exchange.proceeds, ``ShareForShare.Exchange.purchaserCost,
            ``ShareForShare.Exchange.pucGrind, ``ShareForShare.Exchange.classGrind, ``ShareForShare.AffiliateTransfer.shareCost,
            ``ShareForShare.AffiliateTransfer.proceeds, ``ShareForShare.no_gain, ``ShareForShare.purchaser_le_puc,
            ``ShareForShare.puc_after, ``ShareForShare.control_excluded] },
        { id := "R185", kind := .law, title := "Expenditures paid with options or shares, and contingent amounts", citation := "ITA 143.3; 143.4"
          statement := "An expenditure does not include what is paid by granting an option, and a corporation's expenditure " ++
            "paid by issuing shares is reduced by the excess of their value over what it received (or the exercise price); " ++
            "an expenditure the taxpayer has a right to reduce is reduced by the contingent amount less what it paid for the " ++
            "right, restored as paid later, and a right arising later is income. Proven: neither ever exceeds the expenditure " ++
            "otherwise, shares issued at value leave it whole, and a right paid for in full does not reduce it."
          lean := [``ExpenditureLimits.Issued.amount, ``ExpenditureLimits.Issued.shareExcess, ``ExpenditureLimits.Contingent.amount,
            ``ExpenditureLimits.laterPayment, ``ExpenditureLimits.subsequent, ``ExpenditureLimits.issued_le, ``ExpenditureLimits.fair_share,
            ``ExpenditureLimits.contingent_le, ``ExpenditureLimits.paid_for] },
        { id := "R186", kind := .law, title := "Hybrid mismatch arrangements", citation := "ITA 18.4(2)-(7), (10)-(13); 12.7(2), (3)"
          statement := "A payment deductible in Canada but not taxed abroad (or deductible abroad but not taxed in Canada), " ++
            "under a financial instrument or transfer between related parties or in a structured arrangement, because of a " ++
            "difference in how the countries treat it, is a hybrid mismatch: the Canadian deduction is denied, or the Canadian " ++
            "recipient includes it, to the extent of the mismatch (foreign or Canadian inclusions of 10% or less ignored), " ++
            "except for unknowing participants in a structured arrangement. Proven: the 10% de minimis, no mismatch when fully " ++
            "taxed, the denial never exceeds the deduction, and the structured exception."
          lean := [``HybridMismatch.offset, ``HybridMismatch.canadianMismatch, ``HybridMismatch.foreignMismatch, ``HybridMismatch.hybrid,
            ``HybridMismatch.denied, ``HybridMismatch.included, ``HybridMismatch.de_minimis, ``HybridMismatch.matched,
            ``HybridMismatch.denied_le, ``HybridMismatch.excepted] },
        { id := "R187", kind := .law, title := "Property surrendered to and seized by creditors", citation := "ITA 79(2)-(4); 79.1(2), (5)-(8)"
          statement := "A debtor surrendering property to a creditor for unpaid debts disposes of it for the debts settled " ++
            "(with senior and other debts extinguished or left unsecured, up to cost, or at value if not at arm's length), " ++
            "shared among the properties by value; the creditor's cost is the debts' specified cost shared by value, plus " ++
            "outlays to protect its interest, less reserves; it disposes of the debt at its cost, the rest costing nil for a " ++
            "capital debt or deductible as a bad debt otherwise. Proven: a single property for one debt is disposed of for that " ++
            "debt, each property's share is within the total, a capital debt's remainder costs nothing, and a single property's " ++
            "cost is the debt's specified cost."
          lean := [``SurrenderSeizure.Surrender.d, ``SurrenderSeizure.Surrender.e, ``SurrenderSeizure.Surrender.total,
            ``SurrenderSeizure.Surrender.proceeds, ``SurrenderSeizure.Seizure.cost, ``SurrenderSeizure.Seizure.remainingCost,
            ``SurrenderSeizure.Seizure.badDebt, ``SurrenderSeizure.single, ``SurrenderSeizure.proceeds_le, ``SurrenderSeizure.capital_nil,
            ``SurrenderSeizure.single_cost] },
        { id := "R188", kind := .law, title := "Capitalizing the cost of borrowed money", citation := "ITA 21(1)-(5)"
          statement := "A taxpayer acquiring depreciable property (or incurring resource expenses) with borrowed money may elect " ++
            "to add the interest and financing costs of that year and the 3 before it to the property's cost (or the resource " ++
            "pool) instead of deducting them, and may continue in later years only while each year since has been capitalized " ++
            "in full. Proven: a partial election ends the chain, never more is capitalized than the costs, and capitalized and " ++
            "deducted add up to them."
          lean := [``CapitalizedInterest.chain, ``CapitalizedInterest.Borrowing.counted, ``CapitalizedInterest.Borrowing.capitalized,
            ``CapitalizedInterest.Borrowing.deducted, ``CapitalizedInterest.chain_le, ``CapitalizedInterest.broken,
            ``CapitalizedInterest.capitalized_le, ``CapitalizedInterest.split] },
        { id := "R189", kind := .law, title := "Amalgamations: uncancelled shares, resource pools, exchanged shares", citation := "ITA 87(1.1), (1.2), (4.1)-(4.4)"
          statement := "On a vertical or sister merger, shares not cancelled count as shares received, and the resource pools " ++
            "continue as one; a new share issued on the same terms as a predecessor's carries its issue and acquisition " ++
            "dates, grandfathering and Part VI.1 elections; and a flow-through share agreement continues with the new " ++
            "corporation. Proven: kept shares on a vertical merger, pools add up, same terms carry the dates, and different " ++
            "terms lose grandfathering."
          lean := [``AmalgamationDeemings.sharesReceived, ``AmalgamationDeemings.continuedPool, ``AmalgamationDeemings.carry,
            ``AmalgamationDeemings.FlowThrough.continues, ``AmalgamationDeemings.vertical_kept, ``AmalgamationDeemings.pools_add,
            ``AmalgamationDeemings.same_dates, ``AmalgamationDeemings.lose_grandfather], uses := ["R169", "R170"] },
        { id := "R190", kind := .law, title := "What a parent inherits on a winding-up", citation := "ITA 88(1)(e.1)-(e.31), (e.6), (e.61), (e.7), (e.9), (f)"
          statement := "On a winding-up under 88(1), the subsidiary's reserves are claimed in its last year, its investment " ++
            "tax credits (limited after an acquisition of control to tax on the same business), gifts and foreign tax credits " ++
            "carry to the parent, the association tests count its taxable income and limits, and its depreciable property keeps " ++
            "its capital cost with the difference deemed allowance claimed. Proven: the parent's undepreciated capital cost is " ++
            "the subsidiary's proceeds, its capital cost never falls below the subsidiary's, and limited credits never exceed " ++
            "the tax on the same business."
          lean := [``WindingUpContinuity.Depreciable.parentCapitalCost, ``WindingUpContinuity.Depreciable.deemedAllowance,
            ``WindingUpContinuity.Depreciable.parentUcc, ``WindingUpContinuity.merge, ``WindingUpContinuity.usableCredits,
            ``WindingUpContinuity.combined, ``WindingUpContinuity.subsidiaryAfter, ``WindingUpContinuity.ucc_is_proceeds,
            ``WindingUpContinuity.keeps_cost, ``WindingUpContinuity.credits_le], uses := ["R32"] },
        { id := "R191", kind := .law, title := "Foreign mergers, and new shares deemed listed", citation := "ITA 87(8)-(8.2), (10)"
          statement := "When non-resident corporations merge so that substantially all their property, liabilities and shares " ++
            "pass to the new (or parent) corporation, a Canadian shareholder receiving only shares rolls over at its adjusted " ++
            "cost base unless it elects out; and a listed share exchanged on a public amalgamation and redeemed within 60 days " ++
            "stays listed until then. Proven: the rollover leaves no gain and carries the cost, electing out taxes the value, " ++
            "and without substantially all the property there is no foreign merger."
          lean := [``ForeignMerger.Merger.foreign, ``ForeignMerger.rolls, ``ForeignMerger.proceeds, ``ForeignMerger.gain,
            ``ForeignMerger.newCost, ``ForeignMerger.deemedListed, ``ForeignMerger.no_gain, ``ForeignMerger.elect_out,
            ``ForeignMerger.needs_property] },
        { id := "R192", kind := .law, title := "Reserves, pools and carryforwards on an amalgamation", citation := "ITA 87(2)(h), (i), (l), (m), (v), (z)"
          statement := "An amalgamated corporation takes over its predecessors' receivables and doubtful debt and instalment " ++
            "reserves, capital gains reserves (brought into income and claimable again), SR&ED pools, unused gifts and unused " ++
            "foreign tax credits. Proven: the balances add the predecessors', the new reserve never exceeds theirs, and every " ++
            "carryforward year is kept."
          lean := [``AmalgamationPools.total, ``AmalgamationPools.reservesIncluded, ``AmalgamationPools.scientificPool,
            ``AmalgamationPools.capitalGainsReserve, ``AmalgamationPools.gifts, ``AmalgamationPools.foreignTaxCredits,
            ``AmalgamationPools.total_append, ``AmalgamationPools.reserve_le, ``AmalgamationPools.gifts_kept], uses := ["R166", "R174"] },
        { id := "R193", kind := .law, title := "SR&ED pools and credits after an acquisition of control", citation := "ITA 37(6.1); 127(9.1), (9.2)"
          statement := "After a loss restriction event, the SR&ED pool built before it survives only against income from the " ++
            "same (or a similar) business, and the investment tax credits earned before it only against the share of tax on " ++
            "that income (and refundable Part VII tax); the rest is ground or denied. Proven: a discontinued business keeps " ++
            "nothing, the usable pool is within the same business's income, no same-business income denies all the credits, " ++
            "and all income from the same business leaves the whole tax available."
          lean := [``ControlChange.Pool.preEvent, ``ControlChange.Pool.reduction, ``ControlChange.Pool.usable,
            ``ControlChange.Credits.sameBusinessTax, ``ControlChange.Credits.denied, ``ControlChange.discontinued,
            ``ControlChange.usable_le, ``ControlChange.no_business, ``ControlChange.all_same], uses := ["R166"] },
        { id := "R194", kind := .law, title := "Suspended losses on money lenders' and adventurers' property", citation := "ITA 18(13)-(16)"
          statement := "A money lender's loss on a share or debt held in its lending business, or a trader's loss on inventory " ++
            "of an adventure in trade, is suspended when it or an affiliated person holds the same or an identical property " ++
            "30 days after, and recognized when the group has been out of it for 30 days, on an emigration, just before an " ++
            "acquisition of control, or on a winding-up. Proven: the loss is never lost, it is allowed at once without a " ++
            "substitute, and other property is outside."
          lean := [``InventoryLossSuspension.applies, ``InventoryLossSuspension.lossNow, ``InventoryLossSuspension.suspended,
            ``InventoryLossSuspension.lossReleased, ``InventoryLossSuspension.conserved, ``InventoryLossSuspension.no_substitute,
            ``InventoryLossSuspension.other_outside], uses := ["D"] },
        { id := "R195", kind := .law, title := "CCPC and substantive CCPC status", citation := "ITA 125(7) \"Canadian-controlled private corporation\"; 248(1) \"substantive CCPC\""
          statement := "A private Canadian corporation is a CCPC unless non-residents and public corporations control it (as a " ++
            "group, in fact, or on aggregating their shares), or a class of its shares is listed (or, for the income pools, it " ++
            "elected out); a private corporation that is not a CCPC but is controlled by Canadian resident individuals (or would " ++
            "be on aggregating their shares) is a substantive CCPC. Proven: a foreign majority or a listing excludes it, the two " ++
            "statuses exclude each other, and the election matters only for the pools."
          lean := [``CcpcStatus.votes, ``CcpcStatus.ccpc, ``CcpcStatus.substantive, ``CcpcStatus.foreign_majority, ``CcpcStatus.listed_out,
            ``CcpcStatus.exclusive, ``CcpcStatus.election_pools_only] },
        { id := "R196", kind := .law, title := "Goodwill and class 14.1", citation := "ITA 13(34)-(39); 20(1)(b)"
          statement := "Each business has one goodwill property, added to by goodwill acquired and by capital outlays that buy " ++
            "no property, and reduced (up to its cost) by goodwill disposed of and by capital receipts; former eligible capital " ++
            "property entered class 14.1 in 2017 at 4/3 of the cumulative eligible capital, with the difference deemed claimed, " ++
            "and on its disposal a quarter is added back so the never-deductible quarter is not recaptured; incorporation costs " ++
            "are deductible up to $3,000. Proven: goodwill disposed of and left add up to its cost, the 2017 allocation is within " ++
            "the class, the add-back is at most a quarter of the proceeds, and the incorporation deduction at most $3,000."
          lean := [``GoodwillClass.disposedCost, ``GoodwillClass.Outlay.goodwill, ``GoodwillClass.receiptProceeds,
            ``GoodwillClass.Transition.capitalCost, ``GoodwillClass.Transition.goodwillCost, ``GoodwillClass.Transition.deemedAllowance,
            ``GoodwillClass.deemedAddition, ``GoodwillClass.goodwillLimit, ``GoodwillClass.incorporation, ``GoodwillClass.goodwill_split,
            ``GoodwillClass.allocation_within, ``GoodwillClass.quarter, ``GoodwillClass.incorporation_le], uses := ["R96"] },
        { id := "R197", kind := .law, title := "Taxable capital employed in Canada", citation := "ITA 181.2(1)-(4)"
          statement := "A corporation's capital is its equity, untaxed reserves, loans, bonds and long-term debts (with its " ++
            "partnerships' share), less deficits and deferred tax debits; less its investments in other corporations and " ++
            "partnerships, it is taxable capital, and its Canadian proportion is taxable capital employed in Canada, which " ++
            "(with associated corporations') grinds the small business limit. Proven: never more than the capital, a pure " ++
            "holding company has none, and a wholly Canadian corporation's is all of it."
          lean := [``TaxableCapital.capital, ``TaxableCapital.taxableCapital, ``TaxableCapital.employedInCanada,
            ``TaxableCapital.toBusinessLimit, ``TaxableCapital.employed_le, ``TaxableCapital.holding, ``TaxableCapital.all_canadian],
          uses := ["R72"] },
        { id := "R198", kind := .law, title := "Aggregate and adjusted aggregate investment income", citation := "ITA 129(4) \"aggregate investment income\"; 125(7) \"adjusted aggregate investment income\", \"active asset\""
          statement := "Aggregate investment income is net taxable capital gains (less net capital losses deducted) and property " ++
            "income other than deductible dividends, less property losses; the adjusted amount leaves out gains on active assets " ++
            "and the loss deduction, counts portfolio dividends, specified investment business income and life insurance " ++
            "amounts, and ignores the 91(4) deduction; the group's adjusted amount grinds the business limit. Proven: active " ++
            "asset gains never count, a portfolio dividend leaves AII unchanged, and the net capital loss deduction does not " ++
            "reduce the adjusted amount."
          lean := [``AdjustedInvestmentIncome.aii, ``AdjustedInvestmentIncome.aaii, ``AdjustedInvestmentIncome.toBusinessLimit,
            ``AdjustedInvestmentIncome.active_gains_out, ``AdjustedInvestmentIncome.portfolio_counts,
            ``AdjustedInvestmentIncome.ncl_ignored], uses := ["R72"] },
        { id := "R199", kind := .law, title := "Film and video production credits", citation := "ITA 125.4(1), (3), (5); 125.5(1), (3)"
          statement := "A certified Canadian film or video production earns a refundable credit of 25% of its labour " ++
            "expenditure, capped at 60% of the production's cost net of assistance (so at most 15% of it), which then reduces " ++
            "the production's cost; an accredited production services company earns 16% of its Canadian labour expenditure " ++
            "net of assistance. Proven: the 15% cap, no credit without the certificate, and the 16% cap."
          lean := [``FilmCredits.Production.paraA, ``FilmCredits.Production.paraB, ``FilmCredits.Production.qualified,
            ``FilmCredits.Production.credit, ``FilmCredits.Production.costAfterCredit, ``FilmCredits.Services.qualified,
            ``FilmCredits.Services.credit, ``FilmCredits.fifteen_percent, ``FilmCredits.uncertified, ``FilmCredits.services_le] },
        { id := "R200", kind := .law, title := "The clean technology investment tax credit", citation := "ITA 127.45(1), (2), (4)-(6), (10)-(13); 127.46(2), (6), (7)"
          statement := "A taxable Canadian corporation (or REIT) earns a refundable credit of 30% (15% in 2034) of the capital " ++
            "cost, net of assistance, of clean technology property available for use from March 28, 2023, reduced by 10 " ++
            "points unless it elects to meet the prevailing wage and apprenticeship requirements (with per-day and per-hour " ++
            "additions to tax if it then falls short); disposing of, converting or exporting the property within 10 years " ++
            "recaptures the credit in proportion to the proceeds or value. Proven: at most 30%, 20% without the election, and " ++
            "never more recaptured than the credit."
          lean := [``CleanTechnology.rate, ``CleanTechnology.Property.base, ``CleanTechnology.Property.appliedRate,
            ``CleanTechnology.Property.credit, ``CleanTechnology.recapture, ``CleanTechnology.labourPenalty, ``CleanTechnology.rate_le,
            ``CleanTechnology.credit_le, ``CleanTechnology.reduced, ``CleanTechnology.recapture_le], uses := ["R180"] },
        { id := "R201", kind := .law, title := "The clean hydrogen investment tax credit", citation := "ITA 127.48(1)-(3), (16)-(18); 127.46(2)"
          statement := "A taxable Canadian corporation earns a refundable credit on clean hydrogen property by the project's " ++
            "expected carbon intensity: 40% under 0.75, 25% under 2, 15% under 4 (15% for clean ammonia equipment), halved in " ++
            "2034 and nil after, 10 points less without the labour election; late compliance reports cost 4% a year of the " ++
            "credits, and a higher actual intensity claws back the difference in rates. Proven: never more than 40%, nil at " ++
            "4 or more, the penalty within the credits, and no recovery within the same tier."
          lean := [``CleanHydrogen.rate, ``CleanHydrogen.Property.appliedRate, ``CleanHydrogen.Property.credit,
            ``CleanHydrogen.Property.recovery, ``CleanHydrogen.latePenalty, ``CleanHydrogen.rate_le, ``CleanHydrogen.dirty,
            ``CleanHydrogen.penalty_le, ``CleanHydrogen.same_tier], uses := ["R200"] },
        { id := "R202", kind := .law, title := "The CCUS tax credit and its recovery", citation := "ITA 127.44(1), (2), (12); 211.92(2)-(4)"
          statement := "Carbon capture, transportation, storage and use expenditures earn a refundable credit (60% for direct air " ++
            "capture, 50% for other capture, 37.5% for transportation, storage and use, halved from 2036 and nil after 2040), " ++
            "measured by the share of captured carbon expected to go to eligible uses; if the actual share over a project " ++
            "period falls more than five points short of the projection, the excess credit is recovered, all of it below 10%. " ++
            "Proven: never more than 60%, no recovery within five points, no credit without eligible use, and the accelerated " ++
            "recovery takes the whole credit."
          lean := [``CarbonCapture.rate, ``CarbonCapture.credit, ``CarbonCapture.effectiveActual, ``CarbonCapture.recovery,
            ``CarbonCapture.preOperation, ``CarbonCapture.rate_le, ``CarbonCapture.within_five, ``CarbonCapture.no_use,
            ``CarbonCapture.accelerated], uses := ["R200"] },
        { id := "R203", kind := .law, title := "The clean electricity investment tax credit", citation := "ITA 127.491(1)-(3), (15)-(18); 127.46(2)"
          statement := "Clean electricity property acquired from April 16, 2024 to 2034 earns 15% of its capital cost (5% " ++
            "without the labour election), deemed paid on account of tax or, for a tax-exempt entity that agrees to be bound, " ++
            "paid by the Minister; a disposition within 10 years (20 for natural gas) repays the credit in proportion to the " ++
            "proceeds, and a natural gas system whose emissions average over 68.5 tonnes per gigawatt hour repays it all. " ++
            "Proven: at most 15%, nothing for an exempt entity that has not agreed, and never more repaid than the credit."
          lean := [``CleanElectricity.rate, ``CleanElectricity.Property.eligible, ``CleanElectricity.Property.credit,
            ``CleanElectricity.recapture, ``CleanElectricity.gasRecovery, ``CleanElectricity.rate_le, ``CleanElectricity.credit_le,
            ``CleanElectricity.unagreed, ``CleanElectricity.recapture_le], uses := ["R200"] },
        { id := "R204", kind := .law, title := "The clean technology manufacturing credit, and one credit per property", citation := "ITA 127.49(1), (2), (9)-(12); 127.47(3), (4.1)"
          statement := "Clean technology manufacturing and critical mineral processing equipment earns 30% of its capital cost " ++
            "from 2024 to 2031, stepping down to 20%, 10% and 5% and then nil, recaptured in proportion to the proceeds on a " ++
            "disposition, conversion or export within 10 years; each property earns only one clean economy credit, and a " ++
            "limited partner's credits are capped at its at-risk amount. Proven: at most 30%, never more recaptured than the " ++
            "credit, the credit chosen is the best available, and the at-risk cap."
          lean := [``CleanManufacturing.rate, ``CleanManufacturing.Property.credit, ``CleanManufacturing.recapture,
            ``CleanManufacturing.best, ``CleanManufacturing.limitedPartnerCap, ``CleanManufacturing.rate_le,
            ``CleanManufacturing.credit_le, ``CleanManufacturing.recapture_le, ``CleanManufacturing.best_is_best,
            ``CleanManufacturing.capped], uses := ["R200", "R201", "R202", "R203"] },
        { id := "R205", kind := .law, title := "Applying investment tax credits against tax", citation := "ITA 127(5); 127(9) \"investment tax credit\" (c), (e), (f)"
          statement := "Investment tax credits are deducted from tax otherwise payable: first those of the year and earlier years " ++
            "within the carryforward window, oldest first, then those of the next 3 years carried back, never more than the " ++
            "tax; what is used reduces the ledger, and credits beyond the window expire. Proven: each step takes at most the " ++
            "room left, the claim never exceeds the tax, and with no tax nothing is used."
          lean := [``CreditCarryover.take, ``CreditCarryover.claim, ``CreditCarryover.expiring, ``CreditCarryover.take_le,
            ``CreditCarryover.claim_le, ``CreditCarryover.no_tax], uses := ["R166"] },
        { id := "R206", kind := .law, title := "The Atlantic investment tax credit and the apprenticeship job creation credit", citation := "ITA 127(9) \"qualified property\", \"qualified resource property\", \"specified percentage\" (a)(iii), (a.1), \"apprenticeship expenditure\", \"eligible salary and wages\""
          statement := "New buildings, machinery and equipment for manufacturing, farming, fishing, logging and the like in the " ++
            "Atlantic provinces, the Gaspé and the offshore region earn a 10% credit (resource property: 10% to 2013, 5% in " ++
            "2014 and 2015, then nil unless grandfathered, nil from 2017); each apprentice in the first two years earns the " ++
            "lesser of $2,000 and 10% of eligible wages. Proven: the $2,000 cap and when it is reached, no credit outside the " ++
            "region, and resource property earns nothing from 2017."
          lean := [``InvestmentCredits.atlanticCredit, ``InvestmentCredits.resourceRate, ``InvestmentCredits.resourceCredit,
            ``InvestmentCredits.apprenticeship, ``InvestmentCredits.apprenticeships, ``InvestmentCredits.apprentice_cap,
            ``InvestmentCredits.full_cap, ``InvestmentCredits.elsewhere, ``InvestmentCredits.resource_ended], uses := ["R205"] },
        { id := "R207", kind := .law, title := "Foreign resource expenses", citation := "ITA 66.21(1) \"adjusted cumulative foreign resource expense\", \"global foreign resource limit\", (3), (4)"
          statement := "A resident taxpayer deducts, for each country, the greater of 10% of its foreign resource pool and the " ++
            "least of 30% of it, its resource income from the country and its net foreign resource income, plus whatever part " ++
            "of its global limit (its foreign resource income base, and 30% of all its pools, less those amounts) it designates " ++
            "to the country; a negative pool is income. Proven: at least 10% of the pool, and never more than the pool."
          lean := [``ForeignResource.paraA, ``ForeignResource.totalA, ``ForeignResource.globalLimit, ``ForeignResource.designationsValid,
            ``ForeignResource.deduction, ``ForeignResource.negative, ``ForeignResource.floor, ``ForeignResource.deduction_le,
            ``ForeignResource.paraA_le], uses := ["R169"] },
        { id := "R208", kind := .law, title := "Successor resource pools, and pools after an acquisition of control", citation := "ITA 66.7(3)-(5), (10)"
          statement := "A corporation that acquires resource property may deduct the original owner's remaining exploration " ++
            "pool in full, development pool at 30% and oil and gas property pool at 10%, but only against its income from the " ++
            "acquired properties (less other successor claims); after an acquisition of control, a corporation's own pools " ++
            "become successor pools, sheltering only income from the properties it then held. Proven: never more than the " ++
            "income from the properties, nor than the remaining pool, and no old-property income shelters nothing."
          lean := [``SuccessorPools.Pool.rate, ``SuccessorPools.Successor.paraA, ``SuccessorPools.Successor.paraB,
            ``SuccessorPools.Successor.deduction, ``SuccessorPools.afterControl, ``SuccessorPools.deduction_le_income,
            ``SuccessorPools.deduction_le_pool, ``SuccessorPools.no_old_income], uses := ["R169"] },
        { id := "R209", kind := .law, title := "Immediate expensing", citation := "ITR 1100(0.1), (0.2); 1104(3.1)-(3.3)"
          statement := "A CCPC (from April 19, 2021, property available for use before 2024) or a resident individual or their " ++
            "partnership (from 2022, before 2025) may deduct in full, up to $1.5 million a year shared among associated persons, " ++
            "the cost of new or arm's length depreciable property other than buildings, goodwill and the like, designated in " ++
            "the year (for others than a CCPC, up to the business's income). Proven: the limit is at most $1.5 million, the " ++
            "deduction never exceeds the limit or the property's cost, and buildings are never eligible."
          lean := [``ImmediateExpensing.Property.eligible, ``ImmediateExpensing.limit, ``ImmediateExpensing.designatedUcc,
            ``ImmediateExpensing.deduction, ``ImmediateExpensing.limit_le, ``ImmediateExpensing.deduction_le,
            ``ImmediateExpensing.buildings_out], uses := ["R96"] },
        { id := "R210", kind := .law, title := "Capital cost allowance on rental property", citation := "ITR 1100(11)-(14.2); 1101(1ac)"
          statement := "Capital cost allowance on classes with rental buildings is limited to net rental income before it, so it " ++
            "cannot create a rental loss, except for life insurers and real estate corporations (not on leaseholds leased to " ++
            "the landowner); a building is rental property if used principally to earn rent and not in an active business; " ++
            "and each rental building costing $50,000 or more is its own class. Proven: no rental loss is created, a real " ++
            "estate corporation is not limited, and never more than otherwise allowed."
          lean := [``RentalPropertyCca.limit, ``RentalPropertyCca.restricted, ``RentalPropertyCca.allowed, ``RentalPropertyCca.netRental,
            ``RentalPropertyCca.rentalProperty, ``RentalPropertyCca.separateClass, ``RentalPropertyCca.no_loss,
            ``RentalPropertyCca.real_estate, ``RentalPropertyCca.allowed_le], uses := ["R96"] },
        { id := "R211", kind := .law, title := "Leasing property and specified leasing property", citation := "ITR 1100(1.1)-(1.12), (15)-(17)"
          statement := "Capital cost allowance on leasing property is limited to net leasing income, except for corporations " ++
            "whose principal business (90% of gross revenue) is leasing; and on specified leasing property (leased for over a " ++
            "year at arm's length, worth over $25,000) to the principal that would have been repaid on a notional loan of its " ++
            "value at the prescribed rate, compounded semi-annually, by the lease payments, nil in the year of acquisition if " ++
            "first used by such a lease. Proven: the notional principal never exceeds the loan, the allowance never exceeds " ++
            "the property's value, and a leasing corporation is not limited."
          lean := [``LeasingPropertyCca.leasingAllowed, ``LeasingPropertyCca.leasingCorporation, ``LeasingPropertyCca.specified,
            ``LeasingPropertyCca.amortize, ``LeasingPropertyCca.specifiedAllowed, ``LeasingPropertyCca.amortize_le,
            ``LeasingPropertyCca.specified_le, ``LeasingPropertyCca.leasing_corp], uses := ["R96", "R210"] },
        { id := "R212", kind := .law, title := "Specified investment business and active business", citation := "ITA 125(7)"
          statement := "A business whose principal purpose is to earn income from property (not a credit union's, nor leasing " ++
            "movable property) is a specified investment business, unless it employs more than five full-time employees " ++
            "throughout the year or an associated corporation's services stand in for them (never for a prescribed " ++
            "labour-sponsored venture capital corporation); any other business, not a personal services business, is an " ++
            "active business. Proven: six full-time employees make it active, and a business not principally earning " ++
            "property income, or leasing equipment, is never a specified investment business."
          lean := [``BusinessCharacter.Business.specifiedInvestment, ``BusinessCharacter.Business.character,
            ``BusinessCharacter.activeIncome, ``BusinessCharacter.investmentIncome, ``BusinessCharacter.six_employees,
            ``BusinessCharacter.not_property, ``BusinessCharacter.equipment_leasing], uses := ["R136"] },
        { id := "R213", kind := .law, title := "Upstream loans from foreign affiliates", citation := "ITA 90(6)-(15)"
          statement := "A loan from a foreign affiliate (or its partnership) to a specified debtor, unless 15(2) applies or a " ++
            "90(8) exception does (repaid within two years, ordinary course, an arm's length lending business), includes the " ++
            "loan times the surplus entitlement in the creditor less that in an affiliate debtor; back-to-back loans are " ++
            "traced to the initial lender; a Canadian corporation may reserve what the affiliate's surplus would have sheltered " ++
            "as a dividend, added back each next year, and deducts the specified amount pro rata as the loan is repaid. " ++
            "Proven: the specified amount never exceeds the loan, sister affiliates of equal entitlement give nothing, arm's " ++
            "length debtors and two-year repayments are never included, the reserve never exceeds the inclusion, back-to-back " ++
            "amounts reconcile, and full repayment deducts the whole specified amount."
          lean := [``UpstreamLoans.specifiedAmount, ``UpstreamLoans.weighted, ``UpstreamLoans.Debtor.specified,
            ``UpstreamLoans.Exceptions.applies, ``UpstreamLoans.Loan.inclusion, ``UpstreamLoans.backToBack,
            ``UpstreamLoans.Surplus.hybridCounts, ``UpstreamLoans.Surplus.shelter, ``UpstreamLoans.reserve,
            ``UpstreamLoans.repaymentDeduction, ``UpstreamLoans.schedule, ``UpstreamLoans.specified_le,
            ``UpstreamLoans.same_entitlement, ``UpstreamLoans.arms_length, ``UpstreamLoans.two_years,
            ``UpstreamLoans.reserve_le, ``UpstreamLoans.back_to_back, ``UpstreamLoans.full_repayment], uses := ["R46", "R173"] },
        { id := "R214", kind := .law, title := "Unpaid amounts", citation := "ITA 78"
          statement := "A deductible expense owed to a non-arm's length person and unpaid at the end of the second following " ++
            "year is included in the debtor's income for the third year, or, by a timely joint agreement, deemed paid and lent " ++
            "back (a late agreement also includes 25%); a corporation wound up before then includes it on winding-up; and " ++
            "remuneration unpaid 180 days after the year end is deductible only when paid, to the exclusion of 78(1). " ++
            "Proven: never more is included than the expense, a late agreement includes no more than none, remuneration is " ++
            "left to 78(4), an expense paid in time has no effect, and 78(4)'s two parts add up to the remuneration."
          lean := [``UnpaidAmounts.Expense.outcome, ``UnpaidAmounts.remunerationSplit, ``UnpaidAmounts.inclusion_le,
            ``UnpaidAmounts.late_le_none, ``UnpaidAmounts.remuneration_out, ``UnpaidAmounts.paid, ``UnpaidAmounts.split_sum] },
        { id := "R215", kind := .law, title := "Deemed year-ends and short years", citation := "ITA 249(3.1), (4); 256(9); 125(5)(b); ITR 1100(3)"
          statement := "An acquisition of control, or becoming or ceasing to be a CCPC, ends the taxation year immediately " ++
            "before and starts a new one, unless the previous year ended within seven days before and the corporation elects " ++
            "to extend it; control acquired during a day is deemed acquired at its start unless elected otherwise; and in a " ++
            "short year the business limit and capital cost allowance are prorated by days over 365. Proven: the new year " ++
            "always begins on the event's day, a stub the election could absorb is at most seven days, another acquisition of " ++
            "control in those days blocks the election, and the prorated limit never exceeds the full one."
          lean := [``DeemedYearEnd.years, ``DeemedYearEnd.withinSevenDays, ``DeemedYearEnd.controlTime,
            ``DeemedYearEnd.businessLimit, ``DeemedYearEnd.cca, ``DeemedYearEnd.new_year_begins, ``DeemedYearEnd.stub,
            ``DeemedYearEnd.stub_short, ``DeemedYearEnd.blocked, ``DeemedYearEnd.business_limit_le,
            ``DeemedYearEnd.start_of_day], uses := ["R109", "R136"] },
        { id := "R216", kind := .law, title := "Corporate emigration", citation := "ITA 128.1(4)(a), (b); 219.1; 219.3"
          statement := "A corporation ceasing to be resident in Canada ends its year and is deemed to dispose of all its " ++
            "property at fair market value, then pays 25% (or a treaty's parent dividend rate, unless a main reason for the " ++
            "move was to reduce the tax) of its property's value over its paid-up capital and debts, the paid-up capital " ++
            "ignored where it becomes a foreign affiliate of a non-resident-controlled Canadian corporation. Proven: the tax " ++
            "never exceeds 25% of the property's value, ignoring the paid-up capital never lowers it, and a corporation " ++
            "whose capital and debts cover its property pays none."
          lean := [``CorporateEmigration.Property.gain, ``CorporateEmigration.Property.income, ``CorporateEmigration.Facts.b,
            ``CorporateEmigration.Facts.rateBp, ``CorporateEmigration.Facts.tax, ``CorporateEmigration.rate_le,
            ``CorporateEmigration.tax_le, ``CorporateEmigration.dumping_raises, ``CorporateEmigration.no_surplus],
          uses := ["R86", "R178", "R215"] },
        { id := "R217", kind := .law, title := "Available-for-use rules", citation := "ITA 13(26)-(32)"
          statement := "No capital cost allowance until property becomes available for use: at the earliest of first use, " ++
            "delivery when capable of production, the special tests, disposition, and the start of the first year beginning " ++
            "more than 357 days after the year of acquisition (a building: use, completion, the same rolling start); a " ++
            "long-term project may elect to have its older unavailable cost become available year by year; property from a " ++
            "non-arm's length person keeps that person's status and acquisition time; and rent to a non-arm's length lessor " ++
            "before availability becomes Class 13 cost. Proven: never later than the rolling start or the disposition, " ++
            "available on acquisition from a non-arm's length user, and the project election never makes more available " ++
            "than the largest eligible cost."
          lean := [``AvailableForUse.rollingStart, ``AvailableForUse.earliest, ``AvailableForUse.Property.availableForUse,
            ``AvailableForUse.uccAddition, ``AvailableForUse.projectSchedule, ``AvailableForUse.leaseCost,
            ``AvailableForUse.earliest_le, ``AvailableForUse.by_rolling_start, ``AvailableForUse.by_disposition,
            ``AvailableForUse.non_arms_length, ``AvailableForUse.project_total], uses := ["R96"] },
        { id := "R218", kind := .law, title := "Accrued interest on transfers of debt, and prepayment penalties", citation := "ITA 20(14), (14.1), (21); 18(9.1)"
          statement := "Interest accrued to a debt's transfer is the seller's income and the buyer's deduction (as is pre-issue " ++
            "interest paid on issue, the issuer having nothing); a holder disposing of a debt at fair market value deducts " ++
            "the interest it included but never received; and a payment to reduce the rate or to repay early is interest to " ++
            "the extent of the value of the interest it replaces, unless it extends or converts the debt or is contingent. " ++
            "Proven: the buyer never deducts more than accrued, the issuer includes nothing, the disposition deduction never " ++
            "exceeds the interest included, deemed interest never exceeds the payment or the foregone interest, and " ++
            "contingent payments are never interest."
          lean := [``DebtTransfers.accrued, ``DebtTransfers.Transfer.transferorInclusion, ``DebtTransfers.Transfer.transfereeDeduction,
            ``DebtTransfers.issueWithInterest, ``DebtTransfers.dispositionDeduction, ``DebtTransfers.Payment.deemedInterest,
            ``DebtTransfers.Payment.deductible, ``DebtTransfers.transferee_le, ``DebtTransfers.issuer_nothing,
            ``DebtTransfers.disposition_le, ``DebtTransfers.deemed_le, ``DebtTransfers.contingent_out], uses := ["R49"] },
        { id := "R219", kind := .law, title := "Reclassification, and acquisitions and dispositions of leased property", citation := "ITA 13(5)-(5.4)"
          statement := "Property moving between classes takes with it depreciation of at least its cost over the old class's " ++
            "balance; a tenant buying the property in which it held a leasehold interest moves the interest's cost and " ++
            "allowance to the property; a lessee buying below value after deducting rent takes a cost of the lesser of value " ++
            "and cost plus that rent, the excess treated as allowance claimed; a gain on such an option is recapture; and a " ++
            "lessor disposing of property rented by a related lessee adds the lesser of that rent and the value over cost. " ++
            "Proven: the old class is never left negative, the leasehold's undepreciated amount moves intact, the lessee's " ++
            "undepreciated capital cost is still only what it paid, its deemed cost never exceeds the value, and the " ++
            "lessor's addition never exceeds the rent."
          lean := [``LeasedPropertyAcquisitions.transferredDepreciation, ``LeasedPropertyAcquisitions.oldUccAfter,
            ``LeasedPropertyAcquisitions.Leasehold.proceeds, ``LeasedPropertyAcquisitions.Purchase.deemedCost,
            ``LeasedPropertyAcquisitions.Purchase.addedDepreciation, ``LeasedPropertyAcquisitions.optionRecapture,
            ``LeasedPropertyAcquisitions.lessorAddition, ``LeasedPropertyAcquisitions.old_class_nonneg,
            ``LeasedPropertyAcquisitions.leasehold_moves, ``LeasedPropertyAcquisitions.ucc_is_cost,
            ``LeasedPropertyAcquisitions.deemed_le_value, ``LeasedPropertyAcquisitions.lessor_le], uses := ["R96"] },
        { id := "R220", kind := .law, title := "Corporate instalments", citation := "ITA 157(1)-(1.4), (2.1); 161(4.1); 248(1) \"balance-due day\""
          statement := "A corporation pays monthly instalments on its estimated tax, its first instalment base, or its second " ++
            "base for two months and the rest of the first over ten; a small-CCPC (associated taxable income up to $500,000, " ++
            "taxable capital up to $10 million, claiming the small business deduction, compliant) may pay quarterly; none if " ++
            "the tax or base is $3,000 or less; and interest is measured against whichever method gives the least total. " ++
            "Proven: current-method instalments never exceed the tax, the two-base method never exceeds the first base, " ++
            "small taxes need no instalments, and the required total is never more than any method's."
          lean := [``CorporateInstalments.monthly, ``CorporateInstalments.quarterly, ``CorporateInstalments.SmallCcpc.qualifies,
            ``CorporateInstalments.exempt, ``CorporateInstalments.schedule, ``CorporateInstalments.choose,
            ``CorporateInstalments.leastMethod, ``CorporateInstalments.required, ``CorporateInstalments.shortfalls,
            ``CorporateInstalments.balanceDueMonths, ``CorporateInstalments.monthly_current_le,
            ``CorporateInstalments.two_bases_le, ``CorporateInstalments.small_exempt, ``CorporateInstalments.choose_le,
            ``CorporateInstalments.least], uses := ["R136"] },
        { id := "R221", kind := .law, title := "The surplus a foreign affiliate's dividend is paid from", citation := "ITR 5900(1); 5901(1)-(2.1)"
          statement := "A foreign affiliate's dividend comes first from exempt surplus (net of hybrid and taxable deficits), " ++
            "then hybrid surplus, then taxable surplus (each net of the other deficits as the regulation directs), then " ++
            "pre-acquisition surplus; the corporation may elect taxable before hybrid, or the whole dividend from " ++
            "pre-acquisition surplus; a dividend paid more than 90 days into the year has its pre-acquisition portion " ++
            "redetermined at the year end; and each shareholder takes its proportion. Proven: the parts always add up to " ++
            "the dividend, never more comes from exempt surplus than there is, ample exempt surplus with no deficits covers " ++
            "it all, and the election leaves nothing from the surpluses."
          lean := [``SurplusOrdering.offset, ``SurplusOrdering.parts, ``SurplusOrdering.electPreAcquisition,
            ``SurplusOrdering.latePaid, ``SurplusOrdering.share, ``SurplusOrdering.parts_total, ``SurplusOrdering.exempt_le,
            ``SurplusOrdering.all_exempt, ``SurplusOrdering.elect_all_pre], uses := ["R173"] },
        { id := "R222", kind := .law, title := "Failing to withhold or remit, and directors' liability", citation := "ITA 227(8), (9); 227.1"
          statement := "Failing to withhold costs 10% (20% for a repeated knowing failure); remitting late costs 3%, 5%, 7% " ++
            "or 10% by days late (20% repeated and knowing); and the directors at the time are liable with the corporation " ++
            "for the unremitted amounts, but only after the Crown's execution against it fails or its claim is proved in a " ++
            "dissolution or bankruptcy within six months, never for a duly diligent director, never more than two years " ++
            "after resignation, and with contribution among them. Proven: late remittance penalties never exceed 20%, a " ++
            "duly diligent director is never liable, nothing is recoverable until the corporation is pursued, and a " ++
            "director's liability never exceeds the corporation's."
          lean := [``SourceDeductions.failureToWithhold, ``SourceDeductions.Remittance.rate, ``SourceDeductions.failureToRemit,
            ``SourceDeductions.withinTwoYears, ``SourceDeductions.Pursuit.recoverable, ``SourceDeductions.Claim.liability,
            ``SourceDeductions.contribution, ``SourceDeductions.rate_le, ``SourceDeductions.remit_le,
            ``SourceDeductions.diligent, ``SourceDeductions.first_the_corporation, ``SourceDeductions.liability_le] },
        { id := "R223", kind := .law, title := "Reporting in a functional currency", citation := "ITA 261(1)-(9)"
          statement := "Tax results are computed in Canadian dollars, foreign amounts converted at the spot rate for the day " ++
            "they arose, unless a resident corporation elects within 60 days of a year's start to compute them in its " ++
            "functional currency (a qualifying currency that is its books' primary currency); a revocation applies from " ++
            "the first year beginning six months after it; the Act's dollar amounts are then converted at the year's " ++
            "first-day rate, its Canadian-dollar attributes and pre-transition debts at the rate on the last day before, " ++
            "so earlier currency movements on those debts give no gain or loss. Proven: the Canadian dollar is never a " ++
            "functional currency, conversion at par changes nothing, a late election does not apply, a debt repaid at the " ++
            "transition rate gives no gain, and a revocation never reaches back."
          lean := [``FunctionalCurrency.Currency.qualifying, ``FunctionalCurrency.functional, ``FunctionalCurrency.convert,
            ``FunctionalCurrency.Taxpayer.applies, ``FunctionalCurrency.sixMonthsAfter, ``FunctionalCurrency.revocationApplies,
            ``FunctionalCurrency.dollarAmount, ``FunctionalCurrency.transition, ``FunctionalCurrency.debtGain,
            ``FunctionalCurrency.cad_not_functional, ``FunctionalCurrency.par, ``FunctionalCurrency.late_election,
            ``FunctionalCurrency.no_pre_transition_gain, ``FunctionalCurrency.not_retroactive] },
        { id := "R224", kind := .law, title := "A limited partner's resource expenses", citation := "ITA 66.8"
          statement := "A limited partner's shares of the partnership's resource expenses for a fiscal period are limited to " ++
            "its at-risk amount less its share of investment tax credits and farming losses; the excess reduces its shares " ++
            "of oil and gas property, then development, then exploration, then each country's foreign resource expenses, " ++
            "then global foreign expenses, and is carried to its shares of the same classes for the next fiscal period. " ++
            "Proven: the reductions total the lesser of the excess and the shares, a partner fully at risk has none, and " ++
            "they never exceed the shares."
          lean := [``LimitedPartnerResource.Shares.ordered, ``LimitedPartnerResource.reductions, ``LimitedPartnerResource.excess,
            ``LimitedPartnerResource.Shares.reduction, ``LimitedPartnerResource.Shares.deemed, ``LimitedPartnerResource.Shares.carry,
            ``LimitedPartnerResource.reductions_sum, ``LimitedPartnerResource.fully_at_risk, ``LimitedPartnerResource.reduced_le],
          uses := ["R101", "R169"] },
        { id := "R225", kind := .law, title := "Foreign exchange gains and losses", citation := "ITA 39(1.1), (2), (2.01)-(2.03); 40(10), (11)"
          statement := "A currency gain or loss not on income account is a capital gain or loss from disposing of foreign " ++
            "currency (an individual nets them, ignoring the first $200); a foreign currency debt taken over by a " ++
            "non-arm's length holder to avoid that is deemed settled for what the holder paid; and after 111(12) realizes a " ++
            "loss or gain on such a debt at an acquisition of control, a later one is adjusted by it. Proven: never both an " ++
            "individual gain and loss, a net within $200 is ignored, repayment at the original rate gives nothing, the " ++
            "adjustment without history changes nothing, and a debt is never parked without an avoidance purpose."
          lean := [``ForeignExchange.toCanadian, ``ForeignExchange.debtGain, ``ForeignExchange.capital,
            ``ForeignExchange.individualNet, ``ForeignExchange.parked, ``ForeignExchange.parkingGain, ``ForeignExchange.adjusted,
            ``ForeignExchange.not_both, ``ForeignExchange.within_200, ``ForeignExchange.same_rate, ``ForeignExchange.no_history,
            ``ForeignExchange.no_purpose] },
        { id := "R226", kind := .law, title := "The base erosion rules for foreign affiliates", citation := "ITA 95(2)(a.1)-(a.4), (b)"
          statement := "A foreign affiliate's income from selling property whose cost is relevant to a Canadian business (not " ++
            "made or located in its own country), from insuring Canadian risks, from Canadian debts and leases, and from " ++
            "services deductible in Canada or performed by Canadians, is income from a business other than an active " ++
            "business, unless (for sales, insurance and debts) more than 90% of the revenue is from arm's length (foreign) " ++
            "persons. Proven: never more than the sales or services income is caught, and goods made in the affiliate's own " ++
            "country never are."
          lean := [``BaseErosion.Sale.tainted, ``BaseErosion.salesExcepted, ``BaseErosion.salesIncluded,
            ``BaseErosion.insuranceIncluded, ``BaseErosion.debtIncluded, ``BaseErosion.partnershipDebtIncluded,
            ``BaseErosion.servicesIncluded, ``BaseErosion.sales_le, ``BaseErosion.local_goods, ``BaseErosion.services_le],
          uses := ["R173", "R183"] },
        { id := "R227", kind := .law, title := "Patronage dividends", citation := "ITA 135(1), (2), (2.1), (3), (5), (7)"
          statement := "A business deducts the payments it makes, under allocations in proportion to patronage held out to " ++
            "its customers, within the year or 12 months after; if it does not allocate to all customers at the same rate, " ++
            "only up to its income from member business plus its non-member allocations, the rest carried forward against " ++
            "later member income. It withholds 15% of each payment to a taxable Canadian resident beyond $100 in the calendar " ++
            "year, and the recipient includes the payment unless it relates to consumer goods or services. Proven: the " ++
            "deduction never exceeds the payments, withholding never exceeds 15%, the first $100 is never withheld on, and the " ++
            "carryforward never exceeds what was left undeducted."
          lean := [``PatronageDividends.Year.paid, ``PatronageDividends.Year.nonMemberPaid,
            ``PatronageDividends.Year.deduction, ``PatronageDividends.Year.undeducted, ``PatronageDividends.carryforward,
            ``PatronageDividends.withholding, ``PatronageDividends.inclusion, ``PatronageDividends.deduction_le,
            ``PatronageDividends.withholding_le, ``PatronageDividends.first_hundred, ``PatronageDividends.carry_le],
          uses := [] },
        { id := "R228", kind := .law, title := "Currency gains and losses on repaying an upstream loan", citation := "ITA 39(2.1)-(2.3)"
          statement := "A Canadian corporation (or partnership) repaying a loan from a foreign affiliate of a qualifying " ++
            "entity (itself, its wholly-owning Canadian parents, corporations wholly owned in the group, and partnerships of " ++
            "them) reduces its foreign exchange gain or loss by twice the foreign accrual property income the creditor's " ++
            "mirror loss or gain would give those entities, unless they elected before 2019. Proven: the reduction never " ++
            "exceeds the gain or loss, the election turns it off, a wholly-owned creditor's equal mirror amount eliminates " ++
            "it, and with no qualifying entity nothing is reduced."
          lean := [``UpstreamLoanCurrency.Entity.qualifying, ``UpstreamLoanCurrency.Creditor.twice,
            ``UpstreamLoanCurrency.Repayment.reduction, ``UpstreamLoanCurrency.Repayment.adjusted,
            ``UpstreamLoanCurrency.reduction_le, ``UpstreamLoanCurrency.elected_unchanged,
            ``UpstreamLoanCurrency.wholly_owned, ``UpstreamLoanCurrency.outsiders],
          uses := ["R213", "R225"] },
        { id := "R229", kind := .law, title := "A landlord's payment to cancel a lease", citation := "ITA 18(1)(q); 20(1)(z), (z.1)"
          statement := "A landlord's payment to cancel a lease is deductible only over the remaining term it bought back (with " ++
            "renewals, at most 40 years), year by year while it or a non-arm's length person owns the property; in the first " ++
            "year neither does, what is left (half of it for capital property) is deducted at once. Proven: the deductions " ++
            "never exceed the payment, and a property kept throughout a term deducts all of it."
          lean := [``LeaseCancellation.Payment.term, ``LeaseCancellation.Payment.toDay, ``LeaseCancellation.Payment.schedule,
            ``LeaseCancellation.Payment.deductions, ``LeaseCancellation.Payment.neverDeducted,
            ``LeaseCancellation.schedule_le, ``LeaseCancellation.deductions_le, ``LeaseCancellation.owned_throughout],
          uses := [] },
        { id := "R230", kind := .law, title := "Reorganizations among foreign affiliates", citation := "ITA 95(1) \"designated liquidation and dissolution\"; 95(2)(c), (d), (d.1), (e)"
          statement := "A foreign affiliate's exchange of another affiliate's shares (not at a loss) for a third affiliate's " ++
            "shares is deferred, the new shares taking the old relevant cost base less other consideration; foreign mergers " ++
            "roll shares and property over at their relevant cost base; a liquidation into another affiliate rolls property " ++
            "over at its relevant cost base if it is a designated liquidation (90% surplus entitlement, distributions or " ++
            "ownership) or the property is excluded property shares, and otherwise realizes it at fair market value, the " ++
            "shares being disposed of at their cost on a designated liquidation. Proven: no gain on an exchange unless the " ++
            "other consideration exceeds the cost base; one class of shares received carries the cost base exactly; a " ++
            "designated liquidation rolls every property over, and its non-excluded shares realize nothing."
          lean := [``AffiliateReorganizations.Exchange.applies, ``AffiliateReorganizations.Exchange.shareCosts,
            ``AffiliateReorganizations.Exchange.proceeds, ``AffiliateReorganizations.Exchange.gain,
            ``AffiliateReorganizations.mergerRollover, ``AffiliateReorganizations.Liquidation.designated,
            ``AffiliateReorganizations.Distributed.proceeds, ``AffiliateReorganizations.formula,
            ``AffiliateReorganizations.shareProceeds, ``AffiliateReorganizations.no_gain, ``AffiliateReorganizations.one_class,
            ``AffiliateReorganizations.designated_rollover, ``AffiliateReorganizations.designated_share,
            ``AffiliateReorganizations.designated_excluded_le],
          uses := ["R173"] },
        { id := "R231", kind := .law, title := "The capital tax on financial institutions", citation := "ITA 190(1) \"financial institution\"; 190.1(1)-(6); 190.11(a); 190.12; 190.13(a); 190.14; 190.15"
          statement := "A bank, trust company, deposit-taking mortgage lender, life insurer or holding corporation of them pays " ++
            "1.25% of its taxable capital employed in Canada (capital less investments in related financial institutions, in " ++
            "the proportion of its Canadian to total assets) above a $1 billion capital deduction shared within a related " ++
            "group, prorated for a short year; less its Part I tax and its unused Part I tax credits of the 7 years before " ++
            "and 3 after, claimed oldest first, and restricted across an acquisition of control. Proven: the credits claimed " ++
            "never exceed the tax left, each is claimed only to the extent unclaimed, Part I tax at least the gross tax " ++
            "leaves nothing payable, and capital employed under $1 billion bears no tax."
          lean := [``FinancialInstitutionsCapitalTax.Kind.financialInstitution,
            ``FinancialInstitutionsCapitalTax.Balance.capital, ``FinancialInstitutionsCapitalTax.Balance.taxableCapital,
            ``FinancialInstitutionsCapitalTax.Balance.employedInCanada,
            ``FinancialInstitutionsCapitalTax.capitalDeduction, ``FinancialInstitutionsCapitalTax.gross,
            ``FinancialInstitutionsCapitalTax.unusedCredit, ``FinancialInstitutionsCapitalTax.claim,
            ``FinancialInstitutionsCapitalTax.payable, ``FinancialInstitutionsCapitalTax.acrossControl,
            ``FinancialInstitutionsCapitalTax.claim_le, ``FinancialInstitutionsCapitalTax.claim_each,
            ``FinancialInstitutionsCapitalTax.part_I_covers, ``FinancialInstitutionsCapitalTax.under_deduction,
            ``FinancialInstitutionsCapitalTax.payable_le, ``FinancialInstitutionsCapitalTax.across_le],
          uses := [] },
        { id := "R232", kind := .law, title := "A foreign affiliate's exempt, taxable and hybrid surplus", citation := "ITR 5907(1) \"exempt earnings\", \"exempt surplus\", \"taxable earnings\", \"taxable surplus\", \"underlying foreign tax applicable\""
          statement := "A foreign affiliate's active business earnings in Canada or a designated treaty country, while resident " ++
            "in one, and the non-taxable half of its capital gains, are exempt earnings; its other active business earnings, " ++
            "foreign accrual property income and the taxable half of gains are taxable earnings; gains on shares of other " ++
            "affiliates are hybrid; each net of the tax on it. The surplus accounts run forward with earnings, dividends " ++
            "received and dividends paid, and a dividend out of taxable surplus carries the proportionate underlying foreign " ++
            "tax, plus any further amount claimed. Proven: every cent of earnings net of tax lands in exactly one account; a " ++
            "treaty-country affiliate's local active earnings add nothing to taxable surplus; and the tax applicable never " ++
            "exceeds the underlying foreign tax, all of it going with a dividend of the whole taxable surplus."
          lean := [``SurplusAccounts.Year.activeExempt, ``SurplusAccounts.Year.activeTaxable,
            ``SurplusAccounts.Year.taxableGains, ``SurplusAccounts.Year.exemptGains, ``SurplusAccounts.Year.exemptNet,
            ``SurplusAccounts.Year.taxableNet, ``SurplusAccounts.Year.hybridNet, ``SurplusAccounts.roll,
            ``SurplusAccounts.uftApplicable, ``SurplusAccounts.conserved, ``SurplusAccounts.treaty_active,
            ``SurplusAccounts.non_treaty_active, ``SurplusAccounts.uft_all, ``SurplusAccounts.uft_le],
          uses := ["R221"] },
        { id := "R233", kind := .law, title := "SR&ED expenditures and the prescribed proxy amount", citation := "ITA 37(8), (9)-(9.5); 127(9) \"qualified expenditure\", (18), (26); 248(1) \"specified employee\"; ITR 2900(4)-(10)"
          statement := "SR&ED expenditures are, by the traditional method, those all or substantially all or directly " ++
            "attributable to SR&ED in Canada, overhead included; by the proxy method, only salaries for the time on SR&ED, " ++
            "materials, dedicated leases, half of shared leases and work on the taxpayer's behalf, with 55% of the salary " ++
            "base (no bonuses) as a prescribed proxy amount for overhead, capped by other business deductions. A specified " ++
            "employee's salary counts up to five times the Year's Maximum Pensionable Earnings (2.5 times, and 75%, in the " ++
            "proxy base), shared across an associated group only by agreement. Qualified expenditures take 80% of arm's " ++
            "length contracts, none of non-arm's length work or non-taxable suppliers, less assistance, and amounts unpaid " ++
            "180 days after the year wait until paid. Proven: the specified employee caps, the traditional method has no " ++
            "proxy amount, and related contracts never qualify."
          lean := [``ResearchExpenditures.Employee.portion, ``ResearchExpenditures.Employee.expenditure,
            ``ResearchExpenditures.Employee.proxyBase, ``ResearchExpenditures.Facts.salaries,
            ``ResearchExpenditures.Facts.inHouse, ``ResearchExpenditures.Facts.current,
            ``ResearchExpenditures.Facts.proxyAmount, ``ResearchExpenditures.Facts.qualifiedCurrent,
            ``ResearchExpenditures.Facts.qualifiedCapital, ``ResearchExpenditures.specified_cap,
            ``ResearchExpenditures.proxy_specified, ``ResearchExpenditures.traditional_no_proxy,
            ``ResearchExpenditures.related_contracts, ``ResearchExpenditures.contracts_le],
          uses := ["R166"] },
        { id := "R234", kind := .law, title := "Tax deferred cooperative shares", citation := "ITA 135.1"
          statement := "A patronage dividend paid by an agricultural cooperative in shares (issued 2006 to 2030, not redeemable " ++
            "for more, nor within five years but on disability, leaving or death) is included not on receipt but as elected " ++
            "or on disposition, beyond the tax paid balance already elected; the cooperative deducts such payments only up " ++
            "to 85% of member income; nothing is withheld on issue, 15% on redemption; pledging or reducing paid-up capital " ++
            "is a disposition at the patronage amount. Proven: each year, the inclusion and the change in the tax paid " ++
            "balance account exactly for the proceeds, so over any run of years the patronage is taxed once; nothing is " ++
            "included on receipt without an election; the cooperative's deduction is within 85% of member income."
          lean := [``CooperativeShares.Share.qualifies, ``CooperativeShares.allowable,
            ``CooperativeShares.Year.electedInclusion, ``CooperativeShares.Year.inclusion,
            ``CooperativeShares.Year.balance, ``CooperativeShares.inclusions, ``CooperativeShares.cooperativeDeduction,
            ``CooperativeShares.deemedProceeds, ``CooperativeShares.issueWithholding,
            ``CooperativeShares.redemptionWithholding, ``CooperativeShares.accounts, ``CooperativeShares.lifetime,
            ``CooperativeShares.deferred, ``CooperativeShares.cooperative_le],
          uses := ["R227"] },
        { id := "R235", kind := .law, title := "Credit unions", citation := "ITA 137(2)-(7)"
          statement := "A credit union deducts bonus interest and allocations in proportion to borrowing paid within the year " ++
            "or 12 months after; members include borrowing allocations on business or investment loans; payments on members' " ++
            "unlisted shares are interest, not dividends. Its additional deduction (the small business rate on the lesser of " ++
            "taxable income and 4/3 of 5% of member deposits and shares less the preferred-rate amount, beyond the small " ++
            "business base) was phased out by 2017. It may pass its dividends and non-taxable gains to member credit unions, " ++
            "and is a private corporation only for the listed purposes. Proven: no additional deduction for a year after 2016, " ++
            "never more than the full rate on the base, the phase-out never above 100%, the preferred-rate amount never falls."
          lean := [``CreditUnions.paymentsDeduction, ``CreditUnions.memberInclusion, ``CreditUnions.interest,
            ``CreditUnions.maximumCumulativeReserve, ``CreditUnions.preferredRateAmount, ``CreditUnions.phaseOut,
            ``CreditUnions.base, ``CreditUnions.additionalDeduction, ``CreditUnions.allocate, ``CreditUnions.privateFor,
            ``CreditUnions.phased_out, ``CreditUnions.additional_le, ``CreditUnions.phaseOut_le, ``CreditUnions.pra_grows,
            ``CreditUnions.personal_loan],
          uses := ["R136"] },
        { id := "R236", kind := .law, title := "Which capital cost allowance class a property joins", citation := "ITR 1101(1), (1a), (5b.1), (5p), (5q); 1102(14), (14.11), (14.12)"
          statement := "Properties of a class used in different businesses, or in a business and to earn property income, are in " ++
            "separate classes; eligible non-residential buildings and Class 8 office equipment of $1,000 or more may be " ++
            "elected into classes of their own. Property acquired from a non-arm's length person or in a butterfly keeps " ++
            "the transferor's class, except that Class 41 property stays there only up to the transferor's Class 41 " ++
            "balance. Proven: different businesses never share a class, a rollover keeps the transferor's class, and the " ++
            "Class 41 split adds up to the cost without exceeding the transferor's balance."
          lean := [``ClassRules.Property.key, ``ClassRules.pools, ``ClassRules.officeEquipmentEligible,
            ``ClassRules.class41Split, ``ClassRules.separate_businesses, ``ClassRules.rollover_keeps,
            ``ClassRules.split_total, ``ClassRules.split_le],
          uses := ["R96"] },
        { id := "R237", kind := .law, title := "Recapture of SR&ED investment tax credits", citation := "ITA 127(27)-(35)"
          statement := "Property whose cost earned an SR&ED investment tax credit, converted to commercial use or disposed of " ++
            "within 10 years, gives back the lesser of the credit and the credit rate on the proceeds (at arm's length) or " ++
            "value (25% or 50% of it for shared-use equipment); a transferor of the expenditure recaptures the transferee's " ++
            "credit the same way; a sale to a related researcher defers the recapture to that purchaser; a partnership's " ++
            "recapture reduces its credit, the excess going to its members. Proven: never more than the credit, nothing " ++
            "after 10 years or on a sale to a related researcher, all of it at full price, and a partnership has either a " ++
            "remaining credit or a member addition, not both."
          lean := [``ResearchCreditRecapture.SharedUse.pct, ``ResearchCreditRecapture.Event.base,
            ``ResearchCreditRecapture.Event.recapture, ``ResearchCreditRecapture.transferorRecapture,
            ``ResearchCreditRecapture.purchaserRecapture, ``ResearchCreditRecapture.partnership,
            ``ResearchCreditRecapture.recapture_le, ``ResearchCreditRecapture.after_ten,
            ``ResearchCreditRecapture.related_researcher, ``ResearchCreditRecapture.full_price,
            ``ResearchCreditRecapture.partnership_either],
          uses := ["R166", "R233"] },
        { id := "R238", kind := .law, title := "Computing a foreign affiliate's gains, and in what currency", citation := "ITA 95(2)(f), (f.1), (f.12)-(f.15), (i)"
          statement := "A foreign affiliate computes its capital gains and property income as if resident in Canada, without " ++
            "what accrued before any specified person held the property. Gains on excluded property and active business " ++
            "income are computed in its calculating currency (an excluded property gain converted at the disposition date " ++
            "for foreign accrual property income); everything else in Canadian dollars, so currency movements on cost are " ++
            "gains. Currency gains on debt used for excluded property or an active business (or refinancing or hedging it) " ++
            "are excluded property gains, not foreign accrual property income. Proven: at a rate of one the measures agree; " ++
            "a pure currency movement is a Canadian-dollar gain and not a calculating-currency one; the (f.1) gain never " ++
            "exceeds the gain; active business debt gives no foreign accrual property income."
          lean := [``AffiliateGainCurrency.Item.currency, ``AffiliateGainCurrency.convert, ``AffiliateGainCurrency.canadianGain,
            ``AffiliateGainCurrency.calculatingGain, ``AffiliateGainCurrency.specifiedAccrual,
            ``AffiliateGainCurrency.qualifyingDebt, ``AffiliateGainCurrency.fapiFromDebt,
            ``AffiliateGainCurrency.same_rate, ``AffiliateGainCurrency.currency_gain, ``AffiliateGainCurrency.accrual_le,
            ``AffiliateGainCurrency.active_debt],
          uses := ["R173", "R225"] },
        { id := "R239", kind := .law, title := "The Canada Carbon Rebate for Small Businesses", citation := "ITA 127.421"
          statement := "A corporation that was a CCPC throughout its year and filed in time is deemed to have paid, for each " ++
            "designated province and calendar year, the Minister's amount per employee times its employees there, unless it " ++
            "employed more than 499 people in Canada that year. Proven: nothing for a non-CCPC, a large employer's year, or " ++
            "a late return."
          lean := [``CarbonRebate.CalendarYear.rebate, ``CarbonRebate.deemedPaid, ``CarbonRebate.not_ccpc, ``CarbonRebate.large_employer, ``CarbonRebate.late],
          uses := [] },
        { id := "R240", kind := .law, title := "SR&ED bought from non-arm's length suppliers", citation := "ITA 127(11.5)-(11.8)"
          statement := "A qualified expenditure for SR&ED services or property bought from a non-arm's length supplier is the " ++
            "lesser of what was paid and the supplier's adjusted cost: its cost less the markups of its own related " ++
            "suppliers (recursively), bonuses, assistance and what would not be a qualified expenditure; shared-use " ++
            "equipment counts a quarter of its cost each period. Proven: never more than paid nor the supplier's cost, and a " ++
            "plain supplier's cost counts in full."
          lean := [``RelatedSupplies.Supply.adjusted, ``RelatedSupplies.excess, ``RelatedSupplies.Supply.cost,
            ``RelatedSupplies.expenditure, ``RelatedSupplies.sharedUse, ``RelatedSupplies.adjusted_le,
            ``RelatedSupplies.expenditure_le, ``RelatedSupplies.plain_supplier],
          uses := ["R233"] },
        { id := "R241", kind := .law, title := "A financial institution's securities and debt obligations", citation := "ITA 142.4; 142.5(1)-(3); ITR 9203(1)-(3); 9204(1), (5), (6)"
          statement := "A financial institution's mark-to-market property is on income account and revalued each year end. A " ++
            "gain or loss on its other specified debt obligations (proceeds less tax basis and transition amount) is " ++
            "recognized now only for the part due to a change in the debtor's credit; the residual is spread by days over " ++
            "the period to the obligation's amortization date (at most 20 years), accelerated when it stops the business or " ++
            "being a financial institution; indexed obligations and business transfers recognize it all at once. Proven: " ++
            "mark-to-market income over any run of years is the final value less cost; the allocations add up to the " ++
            "residual exactly; acceleration recognizes all of it."
          lean := [``FinancialInstitutionDebt.markToMarket, ``FinancialInstitutionDebt.taxBasis,
            ``FinancialInstitutionDebt.gainOrLoss, ``FinancialInstitutionDebt.residual,
            ``FinancialInstitutionDebt.allocate, ``FinancialInstitutionDebt.accelerate,
            ``FinancialInstitutionDebt.recognized, ``FinancialInstitutionDebt.mark_total,
            ``FinancialInstitutionDebt.allocate_go_sum, ``FinancialInstitutionDebt.allocate_sum,
            ``FinancialInstitutionDebt.accelerate_total, ``FinancialInstitutionDebt.whole_now],
          uses := [] },
        { id := "R242", kind := .law, title := "Accruing a financial institution's return on debt", citation := "ITA 142.3; 142.6(1), (1.1), (1.2); ITR 9100; 9101(1), (2); 9102(1)-(5)"
          statement := "A financial institution amortizes the total return on its specified debt obligations (payments less " ++
            "cost) into income by the level-yield method, adjusting each year for redetermined earlier returns, and catching " ++
            "up anything missed; not for mark-to-market or indexed obligations or while impaired. Becoming a financial " ++
            "institution, or a non-resident's starting or stopping Canadian business use, is a disposition at fair market " ++
            "value. Proven: whatever the yield, the closing balance is cost plus return less payments, so the allocations " ++
            "are exactly the total return when the balance runs out; grouping into years loses nothing; an adjustment is " ++
            "never both included and deducted."
          lean := [``DebtAccrual.totalReturn, ``DebtAccrual.levelYield, ``DebtAccrual.finalBalance, ``DebtAccrual.byYear,
            ``DebtAccrual.accrualAdjustment, ``DebtAccrual.inclusion, ``DebtAccrual.deduction, ``DebtAccrual.catchUp,
            ``DebtAccrual.deemedDisposition, ``DebtAccrual.telescopes, ``DebtAccrual.allocates_total,
            ``DebtAccrual.byYear_sum, ``DebtAccrual.one_way, ``DebtAccrual.deemed_consistent],
          uses := ["R241"] },
        { id := "R243", kind := .law, title := "Financial institutions and mark-to-market property", citation := "ITA 142.2(1)-(4); 248(1) \"restricted financial institution\" (a)-(e.1)"
          statement := "A bank, trust company, credit union, insurer, money lender or investment dealer is a financial " ++
            "institution, as is a corporation controlled by financial institutions (not on a debtor's default) and a " ++
            "trust or partnership more than half held by them, unless it is an investment, mortgage investment, " ++
            "mutual fund or deposit insurance corporation or mutual fund trust. Its shares, fair value specified debt " ++
            "obligations (all of them for a dealer) and fair value tracking property are marked to market, except " ++
            "shares of corporations in which it has a significant interest (relation, or 10% of votes and value, " ++
            "counting related holders) and other excluded property. Proven: status only grows as control chains are " ++
            "followed; excluded entities never qualify, listed ones always do; default control and default or " ++
            "prescribed shares do not count; votes alone are not a significant interest; a related debt or a " ++
            "significant-interest share is never marked to market."
          lean := [``FinancialInstitutions.Entity, ``FinancialInstitutions.Entity.qualifies,
            ``FinancialInstitutions.status, ``FinancialInstitutions.financialInstitution,
            ``FinancialInstitutions.qualifies_mono, ``FinancialInstitutions.status_mono,
            ``FinancialInstitutions.excluded_never, ``FinancialInstitutions.listed_is,
            ``FinancialInstitutions.default_control, ``FinancialInstitutions.significantInterest,
            ``FinancialInstitutions.deemedShares, ``FinancialInstitutions.disregarded,
            ``FinancialInstitutions.needs_value, ``FinancialInstitutions.fairValueProperty,
            ``FinancialInstitutions.Instrument.specified, ``FinancialInstitutions.Property.excluded,
            ``FinancialInstitutions.Property.markToMarket, ``FinancialInstitutions.significant_share,
            ``FinancialInstitutions.debt_needs_fair_value, ``FinancialInstitutions.dealer_debt,
            ``FinancialInstitutions.related_debt],
          uses := [] },
        { id := "R244", kind := .law, title := "An employer's registered pension plan contributions", citation := "ITA 20(1)(q); 147.2(1)-(3), (7), (8); ITR 8516(1)-(3)"
          statement := "An employer deducts registered pension plan contributions made in the year or within 120 days after, for " ++
            "past service of its employees, once: money purchase and multi-employer contributions as the plan is " ++
            "registered, defined benefit contributions only as eligible contributions, recommended by an actuary on a " ++
            "valuation no more than 4 years old and approved by the Minister, which may disregard assets up to the " ++
            "lesser of the surplus and 25% of the liabilities; or prescribed solvency or pension standards " ++
            "contributions, not to a designated plan. Letter of credit payments and a predecessor's former employees " ++
            "count. Proven: the deduction never exceeds the contributions; the disregard is capped; with a surplus up " ++
            "to 25% the current service cost can still be funded, and beyond it a surplus covering that cost forces a " ++
            "contribution holiday; late or already deducted contributions and designated plans get nothing."
          lean := [``EmployerPensionContributions.Valuation.supports,
            ``EmployerPensionContributions.Valuation.disregarded,
            ``EmployerPensionContributions.Valuation.recommendation,
            ``EmployerPensionContributions.Contribution.inWindow,
            ``EmployerPensionContributions.Contribution.employees,
            ``EmployerPensionContributions.Contribution.qualifies, ``EmployerPensionContributions.deduction,
            ``EmployerPensionContributions.deduction_le, ``EmployerPensionContributions.disregard_le,
            ``EmployerPensionContributions.current_service, ``EmployerPensionContributions.holiday,
            ``EmployerPensionContributions.late, ``EmployerPensionContributions.once,
            ``EmployerPensionContributions.designated],
          uses := [] },
        { id := "R245", kind := .law, title := "Assistance applied to investment tax credits, and its repayment", citation := "ITA 20(1)(hh); 127(9) \"investment tax credit\" (e.1); 127(10.7), (10.8), (11.1)(a), (b), (18)-(20)"
          statement := "Assistance or a contract payment for SR&ED reduces the recipient's qualified expenditures year by year " ++
            "until used up; beyond its own and its non-arm's length performers' expenditures it reduces theirs too, " ++
            "and otherwise an agreement can transfer it to them. Assistance for property reduces the capital cost for " ++
            "the credit, as does capitalized interest. Repaying it earns back the specified percentage (15% for " ++
            "SR&ED), and 127(10.7) restores the extra 20% that the earlier year would have had within its expenditure " ++
            "limit; assistance no longer expected is deemed repaid. Repaying a 12(1)(x) amount for a deductible " ++
            "expense is deductible. Proven: assistance is applied at most once in total, never beyond each year's " ++
            "expenditures; the (10.7) addition is at most 20% of the repayment and nil for a year already at its " ++
            "limit; received assistance is never deemed repaid; a property-cost repayment not included is not " ++
            "deductible."
          lean := [``AssistanceRepayments.Applied.total, ``AssistanceRepayments.applyYear,
            ``AssistanceRepayments.apply, ``AssistanceRepayments.creditCapitalCost,
            ``AssistanceRepayments.deemedRepaid, ``AssistanceRepayments.propertyRestored,
            ``AssistanceRepayments.basicRestored, ``AssistanceRepayments.enhancedRestored,
            ``AssistanceRepayments.Repayment.deduction, ``AssistanceRepayments.applyYear_le,
            ``AssistanceRepayments.applyYear_bounds, ``AssistanceRepayments.applied_le,
            ``AssistanceRepayments.excess_reduces_all, ``AssistanceRepayments.enhanced_restored_le,
            ``AssistanceRepayments.at_limit, ``AssistanceRepayments.deemed_none,
            ``AssistanceRepayments.property_cost],
          uses := ["R166"] },
        { id := "R246", kind := .law, title := "Interest and penalties on a corporation's late tax", citation := "ITA 161(1), (2), (2.2); 162(1), (2); 163.1; 235; 248(11); ITR 4301"
          statement := "Unpaid instalments bear interest, compounded daily at the basic rate plus 4 points, from their due days " ++
            "to payment or the balance-due day (payments applied to the earliest first), and unpaid tax bears it " ++
            "after; the interest to the balance-due day is limited to what it would be if nothing were paid less the " ++
            "same interest on the payments made, so early payments offset late ones. Instalment interest over the " ++
            "greater of $1,000 and a quarter of the no-payment interest draws a 50% penalty. A late return costs 5% " ++
            "of the unpaid tax and 1% a month up to 12 (10% and 2% up to 20 on a repeat after a demand), and a large " ++
            "corporation 0.0005% of its capital a month up to 40. Proven: compounding only grows and is monotone; " ++
            "payments account for every instalment exactly once; the limit holds; no penalty under $1,000 and at most " ++
            "half the interest; late filing at most 17% (50% on a repeat), nothing if the tax was paid; at most 40 " ++
            "months."
          lean := [``LateTax.owedRate, ``LateTax.grow, ``LateTax.interestOn, ``LateTax.cover,
            ``LateTax.allocate, ``LateTax.partInterest, ``LateTax.instalmentInterest, ``LateTax.ifNothingPaid,
            ``LateTax.offset, ``LateTax.limited, ``LateTax.arrears, ``LateTax.instalmentPenalty,
            ``LateTax.lateFiling, ``LateTax.repeatLateFiling, ``LateTax.filingPenalty,
            ``LateTax.largeCorporation, ``LateTax.grow_ge, ``LateTax.grow_zero, ``LateTax.grow_mono,
            ``LateTax.cover_total, ``LateTax.allocate_total, ``LateTax.limited_le,
            ``LateTax.penalty_threshold, ``LateTax.penalty_half, ``LateTax.late_filing_le,
            ``LateTax.repeat_le, ``LateTax.paid_no_penalty, ``LateTax.large_cap],
          uses := ["R220"] },
        { id := "R247", kind := .law, title := "Foreign property and foreign affiliate reporting", citation := "ITA 162(7), (10), (10.1), (10.2); 233.3(1)-(3); 233.4(1), (4)"
          statement := "A resident taxpayer or a partnership mostly owned by residents, not tax-exempt, reports its specified " ++
            "foreign property (foreign accounts, property, shares, trusts and debts, but not active business " ++
            "property, foreign affiliates, personal-use property and the like) for a year in which its total cost " ++
            "exceeded $100,000 at any time, and files a return for each foreign affiliate. Failing to file costs $25 " ++
            "a day (between $100 and $2,500); knowingly, $500 a month up to 24 (doubled after a demand); and after 24 " ++
            "months 5% of the property's greatest cost, each net of the others, with affiliate shares held by a " ++
            "controlled affiliate at 20%. Proven: the year's peak is at least every day's total, so one day over " ++
            "$100,000 requires a return; active business property never counts; a nil-income partnership qualifies; " ++
            "the daily penalty is bounded; the three penalties together are their greatest, not their sum; without " ++
            "knowledge only the daily penalty applies."
          lean := [``ForeignReporting.Holding.specified, ``ForeignReporting.Holding.heldOn,
            ``ForeignReporting.totalOn, ``ForeignReporting.peak, ``ForeignReporting.specifiedTaxpayer,
            ``ForeignReporting.partnershipTest, ``ForeignReporting.reportingEntity,
            ``ForeignReporting.affiliateReturns, ``ForeignReporting.dailyPenalty,
            ``ForeignReporting.grossPenalty, ``ForeignReporting.affiliateCost,
            ``ForeignReporting.extendedPenalty, ``ForeignReporting.penalties,
            ``ForeignReporting.total_le_peak, ``ForeignReporting.one_day, ``ForeignReporting.active_excluded,
            ``ForeignReporting.nil_income, ``ForeignReporting.daily_bounds, ``ForeignReporting.greatest,
            ``ForeignReporting.innocent],
          uses := [] },
        { id := "R248", kind := .law, title := "Corporate residence", citation := "ITA 250(4), (5), (5.1)"
          statement := "A corporation incorporated in Canada after April 26, 1965 is deemed resident; one incorporated here " ++
            "earlier is if it was resident or carried on business here since; others are resident where their central " ++
            "management and control is. Articles of continuance move the place of incorporation from then on. A " ++
            "treaty tie-breaker that makes it resident only in the other country makes it non-resident. Proven: a " ++
            "Canadian corporation is resident however managed, unless a treaty says otherwise; the treaty overrides " ++
            "everything; continued out and managed abroad, it is not resident from the continuance; continued in, it " ++
            "is."
          lean := [``CorporateResidence.Corporation, ``CorporateResidence.incorporation,
            ``CorporateResidence.deemedResident, ``CorporateResidence.resident,
            ``CorporateResidence.emigrates, ``CorporateResidence.canadian, ``CorporateResidence.treaty,
            ``CorporateResidence.continued_out, ``CorporateResidence.continued_in],
          uses := ["R216"] },
        { id := "R249", kind := .law, title := "Insurers' policy reserves and the IFRS 17 transition", citation := "ITA 12(1)(e), (e.1); 20(7)(c), (22); 138(3), (4), (12), (16)-(19); 140(1); ITR 1400(1)-(3); 1404"
          statement := "A life insurer deducts a policy reserve up to the positive IFRS 17 amount of Reg. 1404 (remaining " ++
            "coverage and incurred claims less 90% of the contractual service margin, net of reinsurance), and a " ++
            "property and casualty insurer up to that of Reg. 1400 (with 95% of incurred claims and reasonable " ++
            "special reserves); last year's reserve is included, and a negative amount is included and deducted the " ++
            "next year. Policy dividends paid within 12 months are deducted. The transition to IFRS 17 is measured by " ++
            "the base year's reserves recomputed under the new standard, included or deducted in the transition year " ++
            "and reversed over 1,825 days in proportion to each year's days. Proven: a claim never exceeds the " ++
            "maximum and never coexists with a negative amount; reserves only defer (the net inclusions over any run " ++
            "of years are the opening position less the closing one); the reversals never exceed the transition " ++
            "amount."
          lean := [``InsuranceReserves.LifeGroups.amount, ``InsuranceReserves.OtherGroups.amount,
            ``InsuranceReserves.maximum, ``InsuranceReserves.negative, ``InsuranceReserves.Year.claimed,
            ``InsuranceReserves.Year.position, ``InsuranceReserves.netInclusion,
            ``InsuranceReserves.inclusions, ``InsuranceReserves.policyDividends,
            ``InsuranceReserves.Transition.amount, ``InsuranceReserves.daysBefore,
            ``InsuranceReserves.magnitudes, ``InsuranceReserves.reversals,
            ``InsuranceReserves.transitionSchedule, ``InsuranceReserves.claimed_le,
            ``InsuranceReserves.netInclusion_eq, ``InsuranceReserves.telescopes,
            ``InsuranceReserves.reversed_le],
          uses := [] },
        { id := "R250", kind := .law, title := "Property moving in and out of mark-to-market", citation := "ITA 142.5(1), (2); 142.6(1.3)-(1.6), (2), (3), (7)"
          statement := "A financial institution's mark-to-market property is income account and deemed sold and bought back at " ++
            "each year end. A payment card share or securities exchange investment that stops being prescribed is " ++
            "deemed sold at fair market value when it becomes mark-to-market, outside 142.5(1); so is a share at the " ++
            "end of a year of significant interest before it becomes mark-to-market. Property that leaves " ++
            "mark-to-market keeps its last year-end value as cost. These deemed dispositions do not change when a " ++
            "share was acquired; inventory excludes such property; 18(13) does not apply to it. Proven: across any " ++
            "history the amounts on income and own account add up to the final proceeds less the original cost; a " ++
            "marked year is all income account unless it became marked in the year; the significant-interest gain " ++
            "crystallizes at the year end; nothing is recognized after leaving until sale."
          lean := [``MarkToMarketChanges.Year, ``MarkToMarketChanges.step, ``MarkToMarketChanges.history,
            ``MarkToMarketChanges.total, ``MarkToMarketChanges.lastValue, ``MarkToMarketChanges.inventory,
            ``MarkToMarketChanges.superficialLossRule, ``MarkToMarketChanges.conserved,
            ``MarkToMarketChanges.marked_income, ``MarkToMarketChanges.significant_crystallizes,
            ``MarkToMarketChanges.leaving],
          uses := ["R241", "R243"] },
        { id := "R251", kind := .law, title := "Partnerships, non-residents and foreign banks under Part XIII", citation := "ITA 212(13.1)-(13.3)"
          statement := "A partnership paying a non-resident is a resident payer for the part of the payment deductible against " ++
            "its Canadian income; a foreign partnership paid by a resident is a non-resident payee, a Canadian " ++
            "partnership is not; a non-resident paying another non-resident or a foreign partnership is a resident " ++
            "payer for the part deductible against its non-treaty-protected Canadian income; an authorized foreign " ++
            "bank is resident for its Canadian banking business, as payer and payee. Proven: the portion never " ++
            "exceeds the payment, and Part XIII grows with the amount, so no payer owes more than a resident payer " ++
            "would; treaty-protected deductions bear nothing; residents, Canadian partnerships and a foreign bank's " ++
            "Canadian banking business are never taxed as payees."
          lean := [``DeemedResidence.Payer, ``DeemedResidence.Payee, ``DeemedResidence.residentPortion,
            ``DeemedResidence.Payee.nonResidentFor, ``DeemedResidence.partXIII, ``DeemedResidence.portion_le,
            ``DeemedResidence.tax_mono, ``DeemedResidence.le_resident, ``DeemedResidence.treaty_protected,
            ``DeemedResidence.resident_payees],
          uses := ["R82"] },
        { id := "R252", kind := .law, title := "A multinational insurer's Canadian investment income", citation := "ITA 138(9), (12) \"designated insurance property\"; ITR 2400(1); 2401(1)-(4); 2411(1)-(3), (6); 2412(1), (2)"
          statement := "An insurer carrying on business in Canada and abroad includes the revenue from property it designates to " ++
            "back its Canadian business, and a prescribed top-up. It designates investment property worth its mean " ++
            "Canadian reserve liabilities and the rest of its mean Canadian investment fund (the average of two year " ++
            "ends, adjusted for the timing of the year's cash flows), last year's Canadian property first, and " ++
            "Canadian shares only to the equity limit. The top-up is the income that property would earn at the " ++
            "insurer's overall yields on Canadian, equity and foreign property (Canadian yields for small foreign " ++
            "holdings, by election), less what it actually earned and any claim from the excesses of the seven years " ++
            "before, not below nil. Proven: the amount to designate covers both tests; designation never exceeds it, " ++
            "nor the equity limit, nor any property's value; no top-up when designated property earns its attributed " ++
            "income; a claim only reduces the top-up."
          lean := [``DesignatedInsuranceProperty.mean, ``DesignatedInsuranceProperty.cashFlowAdjustment,
            ``DesignatedInsuranceProperty.meanFund, ``DesignatedInsuranceProperty.Property.rank,
            ``DesignatedInsuranceProperty.ordered, ``DesignatedInsuranceProperty.required,
            ``DesignatedInsuranceProperty.designateFrom, ``DesignatedInsuranceProperty.designate,
            ``DesignatedInsuranceProperty.designatedTotal, ``DesignatedInsuranceProperty.designatedEquity,
            ``DesignatedInsuranceProperty.attributed, ``DesignatedInsuranceProperty.excessAccount,
            ``DesignatedInsuranceProperty.prescribed, ``DesignatedInsuranceProperty.inclusion,
            ``DesignatedInsuranceProperty.required_ge, ``DesignatedInsuranceProperty.designated_le,
            ``DesignatedInsuranceProperty.equity_le, ``DesignatedInsuranceProperty.each_le,
            ``DesignatedInsuranceProperty.no_shortfall, ``DesignatedInsuranceProperty.claim_reduces],
          uses := ["R249"] },
        { id := "R253", kind := .law, title := "The branch tax on non-resident insurers", citation := "ITA 219(4), (5.1)-(5.3), (7) \"tax deferred account\", (8); 138(12) \"surplus funds derived from operations\""
          statement := "A non-resident insurer pays no ordinary branch tax. It pays 25% of what it elects to take out of its " ++
            "Canadian investment fund, up to its accumulated surplus funds derived from operations (incomes, gains " ++
            "and deemed losses since 1969 less losses, taxes and gifts, plus pre-1988 transfer excesses, less amounts " ++
            "already taxed, pre-1969 items and earlier rollover elections) beyond its attributed surplus. Ceasing an " ++
            "insurance business, it pays 25% of the accumulated amount attributable to it, less what it and a " ++
            "qualified related corporation that took the business for shares elect, up to the shares' paid-up capital " ++
            "and contributed surplus; the elections form the corporation's tax deferred account, paid out as a deemed " ++
            "dividend when it exceeds that capital or the corporation leaves the group. Proven: the tax within 25% of " ++
            "the ceiling, nil without an election, a full rollover defers the whole tax, the account brought within " ++
            "the capital, and emptied on ceasing to qualify."
          lean := [``InsurerBranchTax.Operations.surplusFunds, ``InsurerBranchTax.Facts.accumulated,
            ``InsurerBranchTax.Facts.ceiling, ``InsurerBranchTax.tax, ``InsurerBranchTax.maxElection,
            ``InsurerBranchTax.cessationTax, ``InsurerBranchTax.taxDeferredAccount,
            ``InsurerBranchTax.deemedDividend, ``InsurerBranchTax.qualifiedRelated, ``InsurerBranchTax.tax_le,
            ``InsurerBranchTax.no_election, ``InsurerBranchTax.rollover_defers,
            ``InsurerBranchTax.account_restored, ``InsurerBranchTax.ceases],
          uses := ["R178", "R252"] },
        { id := "R254", kind := .law, title := "Mutual fund corporations", citation := "ITA 131(1), (1.1), (1.3), (2), (5.1), (5.2), (6) \"capital gains dividend account\", \"capital gains redemptions\", \"refundable capital gains tax on hand\", \"TCP gains balance\", \"pro rata portion\", (8)-(8.3)"
          statement := "A Canadian public corporation investing (or holding real capital property) with at least 95% of its " ++
            "share value redeemable on demand is a mutual fund corporation, unless maintained for non-residents while " ++
            "holding taxable Canadian property and issuing them shares, or held more than 10% by a controlling person " ++
            "or group (except in its first two years with that group's shares worth $5 million or less). Its elected " ++
            "dividends are capital gains dividends to the extent of its capital gains dividend account (late " ++
            "elections cost the lesser of 1% and $500 a year). Each year it adds the least of 28% of taxable income, " ++
            "28% of taxed capital gains and its Part I tax to its refundable capital gains tax on hand, and recovers " ++
            "14% of its capital gains dividends and capital gains redemptions (redemptions' share of that account " ++
            "grossed up and of its unrealized gains), up to the account; refunds reduce the dividend account by " ++
            "100/14. Proven: the refund within the account, the addition within 28% of taxable income, capital gains " ++
            "dividends within the dividend account, refunds plus the account conserved, the late penalty within $500 " ++
            "a year, start-ups exempt from the concentration test, a pro rata portion within the balance."
          lean := [``MutualFundCorporations.Corporation.basic,
            ``MutualFundCorporations.Corporation.nonResidentTaint,
            ``MutualFundCorporations.Corporation.startUp, ``MutualFundCorporations.Corporation.concentrated,
            ``MutualFundCorporations.Corporation.mutualFund, ``MutualFundCorporations.latePenalty,
            ``MutualFundCorporations.Year.addition, ``MutualFundCorporations.Year.capitalGainsRedemptions,
            ``MutualFundCorporations.Year.refund, ``MutualFundCorporations.step, ``MutualFundCorporations.run,
            ``MutualFundCorporations.tcpApplies, ``MutualFundCorporations.tcpBalance,
            ``MutualFundCorporations.proRata, ``MutualFundCorporations.refund_le,
            ``MutualFundCorporations.addition_le, ``MutualFundCorporations.dividend_le,
            ``MutualFundCorporations.conserved, ``MutualFundCorporations.refunds_le,
            ``MutualFundCorporations.penalty_le, ``MutualFundCorporations.start_up,
            ``MutualFundCorporations.proRata_le],
          uses := ["R45", "R253"] },
        { id := "R255", kind := .law, title := "Securities lending arrangements", citation := "ITA 260(1) \"securities lending arrangement\", \"specified securities lending arrangement\", \"qualified security\", (1.1)-(8.1), (8.3)"
          statement := "Lending a qualified security (a listed share, public or government debt, an option on a listed share or " ++
            "a listed trust unit) for compensation, with an identical security expected back, the lender's risk " ++
            "unchanged, no avoidance purpose and, between related parties, an intended term of 270 days or less, is " ++
            "not a disposition, until the lender takes other property for its right. Compensation from a Canadian " ++
            "payer or dealer takes the underlying payment's character (a dividend, eligible for a resident if the " ++
            "original was, trust income, or interest). The payer deducts 2/3 of dividend compensation if a registered " ++
            "dealer (and is deemed to pay the other 1/3 as a dividend), none otherwise (the whole being a dividend " ++
            "paid); interest compensation in full if the short sale is business income, otherwise up to what was " ++
            "included. For Part XIII the payment is interest or a dividend as the underlying, but interest for a " ++
            "foreign share lent between related parties without full collateral, and a lender without a reasonable " ++
            "fee is deemed paid prescribed interest on cash collateral less its rebate. Proven: arm's length terms " ++
            "unlimited, avoidance makes a disposition, the two arrangements exclusive, a dealer's deduction and " ++
            "deemed dividend within the payment, deductions within the payment and the matched inclusion, no " ++
            "character without a qualifying payer, Part XIII portions within the payment, the deemed fee within the " ++
            "prescribed interest."
          lean := [``SecuritiesLending.Security.qualified, ``SecuritiesLending.Arrangement.securitiesLending,
            ``SecuritiesLending.Arrangement.specified, ``SecuritiesLending.Arrangement.disposition,
            ``SecuritiesLending.settlementProceeds, ``SecuritiesLending.Receipt.character,
            ``SecuritiesLending.Payment.deduction, ``SecuritiesLending.rentalDeduction,
            ``SecuritiesLending.Payment.deemedDividendPaid, ``SecuritiesLending.partXIII,
            ``SecuritiesLending.deemedFee, ``SecuritiesLending.portfolioHolding,
            ``SecuritiesLending.arms_length_any_term, ``SecuritiesLending.avoidance_disposes,
            ``SecuritiesLending.exclusive, ``SecuritiesLending.dealer_split, ``SecuritiesLending.matched,
            ``SecuritiesLending.deduction_le, ``SecuritiesLending.ordinary_without_payer,
            ``SecuritiesLending.portions_le, ``SecuritiesLending.fee_le],
          uses := ["R45", "R82", "R254"] },
        { id := "R256", kind := .law, title := "A subsidiary's losses on its winding-up", citation := "ITA 88(1.1), (1.2)"
          statement := "When a Canadian subsidiary is wound up into a Canadian parent owning at least 90% of each class (the " ++
            "rest at arm's length), its unused losses that it could still have deducted become the parent's, from the " ++
            "same business or source, for the parent's year in which the subsidiary's loss year ended, never " ++
            "deductible in a parent year that began before the winding-up began; the parent may elect to treat a loss " ++
            "for a year that began after it as its loss for the year before. After an acquisition of control of the " ++
            "parent (after the winding-up began) or the subsidiary, earlier business and farm losses and business " ++
            "interest expense are deductible only against income from that business carried on for profit, and other " ++
            "non-capital and net capital losses not at all. Proven: none without a qualifying winding-up, never more " ++
            "than what passes, never in the year the loss belongs to, the streaming limit, other-source and net " ++
            "capital losses lost, and the election never making a loss later."
          lean := [``WindingUpLosses.Kind.forward, ``WindingUpLosses.Kind.back,
            ``WindingUpLosses.Kind.streamed, ``WindingUpLosses.Kind.unrestricted,
            ``WindingUpLosses.WindUp.qualifies, ``WindingUpLosses.yearIndex,
            ``WindingUpLosses.WindUp.beganAfter, ``WindingUpLosses.WindUp.lossYear,
            ``WindingUpLosses.Loss.carried, ``WindingUpLosses.WindUp.inPeriod,
            ``WindingUpLosses.WindUp.restricted, ``WindingUpLosses.WindUp.deductible,
            ``WindingUpLosses.nonqualifying, ``WindingUpLosses.le_carried, ``WindingUpLosses.not_own_year,
            ``WindingUpLosses.streamed_le_income, ``WindingUpLosses.lost, ``WindingUpLosses.election_earlier],
          uses := ["R71", "R109", "R190", "R255"] },
        { id := "R257", kind := .law, title := "Carrying costs of land and soft costs of construction", citation := "ITA 18(2), (2.2)-(2.5), (3) \"interest on debt relating to the acquisition of land\", \"land\", (3.1)-(3.3); 10(1.1); 53(1)(h)"
          statement := "Interest on debt to acquire land and property taxes on it are deductible only up to the land's net " ++
            "revenue plus, for a real estate corporation, its base level deduction (prescribed-rate interest on $1 " ++
            "million, shared by agreement among associated corporations and prorated for a year under 51 weeks), " ++
            "unless the land is used in a business other than resale or development or held to earn income from it; " ++
            "the rest is added to the land's inventory cost or adjusted cost base. Land excludes buildings and the " ++
            "land under and around them, except paid parking. Costs attributable to the period of construction, " ++
            "renovation or alteration of a building (and to owning the land under it and its yard), other than " ++
            "capital cost allowance, landscaping and similar amounts, are added to the building's cost; the period " ++
            "ends on completion or substantial use, whichever is first. Proven: the deduction within the costs, " ++
            "deductions and capitalized amounts summing to the costs, exempt uses fully deductible, the limit " ++
            "otherwise, no base level deduction outside real estate or for an associated corporation without an " ++
            "allocation, never more than a full year's interest on $1 million, the period ending by both dates, " ++
            "nothing added after completion, and each outlay either deducted or capitalized."
          lean := [``LandAndSoftCosts.Site.isLand, ``LandAndSoftCosts.Land.carrying,
            ``LandAndSoftCosts.Land.netRevenue, ``LandAndSoftCosts.Land.deduction,
            ``LandAndSoftCosts.Land.capitalized, ``LandAndSoftCosts.baseLevel,
            ``LandAndSoftCosts.allocationValid, ``LandAndSoftCosts.Construction.completion,
            ``LandAndSoftCosts.Outlay.capitalized, ``LandAndSoftCosts.addedToBuilding,
            ``LandAndSoftCosts.deductibleOutlays, ``LandAndSoftCosts.deduction_le,
            ``LandAndSoftCosts.conserved, ``LandAndSoftCosts.exempt, ``LandAndSoftCosts.limited,
            ``LandAndSoftCosts.base_nil, ``LandAndSoftCosts.associated_nil, ``LandAndSoftCosts.base_le,
            ``LandAndSoftCosts.completion_le, ``LandAndSoftCosts.after_completion,
            ``LandAndSoftCosts.soft_conserved],
          uses := ["R49", "R148", "R256"] },
        { id := "R258", kind := .law, title := "Electing to treat a lease as a purchase", citation := "ITA 16.1(1)-(7)"
          statement := "A lessee of depreciable tangible property, leased for more than a year from an arm's length owner " ++
            "taxable in Canada on the lease, may jointly elect to be treated as having bought the property at its " ++
            "fair market value with a loan of that amount from the lessor, bearing interest at the prescribed rate " ++
            "compounded semi-annually. Its lease payments are blended payments: first interest on principal, then " ++
            "interest on unpaid interest, then principal, any excess being interest. When the lease ends, is assigned " ++
            "or the property is subleased, it disposes of the property for the loan plus amounts received on the " ++
            "cancellation or assignment, less the principal repaid and amounts paid; a related assignee continues it " ++
            "at that cost; an addition that raises the rent is a separate lease of the excess. Proven: each payment " ++
            "wholly interest or principal, principal repaid within the principal, principal outstanding plus repaid " ++
            "equal to the loan, the expiry proceeds equal to the principal outstanding, and no election for a term of " ++
            "a year or less."
          lean := [``LeaseElection.Lease.eligible, ``LeaseElection.period, ``LeaseElection.schedule,
            ``LeaseElection.principalRepaid, ``LeaseElection.interestPaid, ``LeaseElection.proceeds,
            ``LeaseElection.assigneeCost, ``LeaseElection.additionalRent, ``LeaseElection.split,
            ``LeaseElection.repaid_le, ``LeaseElection.principal_conserved,
            ``LeaseElection.proceeds_outstanding, ``LeaseElection.eligible_term],
          uses := ["R49", "R96", "R229", "R257"] },
        { id := "R259", kind := .law, title := "Matchable expenditures", citation := "ITA 18.1(1) \"matchable expenditure\", \"right to receive production\", (2)-(5), (7), (8), (10), (14)-(17)"
          statement := "An expenditure to acquire, preserve or protect a right to amounts computed by reference to another's " ++
            "production, revenue, profit or similar is deductible each year only to the least of (a) the lesser of a " ++
            "fifth of it and its share for the year's months of the right's term (at most 240 months, renewals " ++
            "included, 240 if indefinite), (b) the year's income from the right, each with last year's unused amount, " ++
            "and (c) what would otherwise have been deductible to date less what has been deducted. On disposing of " ++
            "the right or its expiry the remainder is deducted, unless the taxpayer or an affiliate holds a " ++
            "substitute around then, in which case the least amount continues until the substitute is gone. A right " ++
            "with a certain return gives no deduction; ceded insurance commissions and expenditures not paid to buy " ++
            "the right from another, not tax shelter related and not for a tax benefit are outside the rules; (a) " ++
            "does not apply where 80% is recovered in the first year. Proven: the deduction within the remainder, " ++
            "total deductions within what was deferred, matched to income before the end, at most a fifth a year plus " ++
            "carry, nothing for a certain return, and the whole remainder on a clean end."
          lean := [``MatchableExpenditures.Right.b, ``MatchableExpenditures.Right.aLimit,
            ``MatchableExpenditures.remaining, ``MatchableExpenditures.Right.a, ``MatchableExpenditures.b,
            ``MatchableExpenditures.releases, ``MatchableExpenditures.deduction, ``MatchableExpenditures.step,
            ``MatchableExpenditures.run, ``MatchableExpenditures.deduction_le,
            ``MatchableExpenditures.deducted_le, ``MatchableExpenditures.matched,
            ``MatchableExpenditures.fifth, ``MatchableExpenditures.certain, ``MatchableExpenditures.ends_all],
          uses := ["R258"] },
        { id := "R260", kind := .law, title := "Tax shelter investments", citation := "ITA 143.2(1) \"limited-recourse amount\", (2)-(8), (10)-(13)"
          statement := "An expenditure on a tax shelter investment is reduced by the limited-recourse debt of the investor and " ++
            "non-arm's length persons relating to it, its at-risk adjustments and those of upper-tier holders. Debt " ++
            "is limited-recourse if recourse is limited, or is deemed so unless there was a bona fide written plan " ++
            "when it arose to repay it and its interest within ten years (not part of a longer series) and interest " ++
            "at least at the prescribed rate is payable annually and paid within 60 days of each year end; a " ++
            "partnership's debt is limited-recourse if recourse against any member is limited; a debt caught only by " ++
            "those deeming rules escapes if repaid within 60 days; one whose records are kept abroad out of the " ++
            "Minister's reach is always caught. At-risk adjustments are any benefits protecting against loss, rights " ++
            "to acquire property counting at least at its value and guarantees at least at the debt outstanding, " ++
            "except resource assistance, arm's length liability insurance, death and similar items. Repaying the debt " ++
            "makes the expenditure to that extent. Proven: the reduced expenditure within the original, commercial " ++
            "debt not caught, prompt repayment rescuing deemed debt but not actual limited recourse, hidden records " ++
            "always caught, the guarantee and right-to-acquire floors, and repayment never reducing the recognized " ++
            "expenditure."
          lean := [``TaxShelterInvestments.Debt.deemed, ``TaxShelterInvestments.Debt.limitedRecourse,
            ``TaxShelterInvestments.Debt.amount, ``TaxShelterInvestments.Protection.amount,
            ``TaxShelterInvestments.Expenditure.limitedRecourse, ``TaxShelterInvestments.Expenditure.atRisk,
            ``TaxShelterInvestments.Expenditure.reduced, ``TaxShelterInvestments.Debt.repay,
            ``TaxShelterInvestments.giftDebt, ``TaxShelterInvestments.reduced_le,
            ``TaxShelterInvestments.commercial, ``TaxShelterInvestments.prompt,
            ``TaxShelterInvestments.actual, ``TaxShelterInvestments.hidden,
            ``TaxShelterInvestments.guarantee_ge, ``TaxShelterInvestments.right_ge,
            ``TaxShelterInvestments.repay_mono],
          uses := ["R259"] },
        { id := "R261", kind := .law, title := "Distress preferred shares", citation := "ITA 80.02(2)-(7); 80(1) \"distress preferred share\""
          statement := "A distress preferred share (a share issued in financial difficulty in place of debt) is a commercial " ++
            "obligation of its issuer: its principal and issue amount are what it was issued for, plus later paid-up " ++
            "capital increases, less paid-up capital returned other than as dividends. Settling a debt with one pays " ++
            "the debt to the lesser of the principal and the paid-up capital added, which becomes the share's issue " ++
            "amount. Settling the share for a new debt pays it by the debt's principal, for another distress " ++
            "preferred share by that share's paid-up capital, and for other shares or property by their value; a " ++
            "share that stops qualifying is settled for its value. Section 80 then applies to what is not paid. " ++
            "Proven: the forgiven amount within the share's amount, debt for shares with paid-up capital at least the " ++
            "principal forgiving nothing, full-value exchanges forgiving nothing, ceasing at full value forgiving " ++
            "nothing, and returns of capital only reducing the share's amount."
          lean := [``DistressPreferredShares.Share.amount, ``DistressPreferredShares.Consideration.paid,
            ``DistressPreferredShares.settlement, ``DistressPreferredShares.paidByShare,
            ``DistressPreferredShares.debtSettlement, ``DistressPreferredShares.ceases,
            ``DistressPreferredShares.forgiven_le, ``DistressPreferredShares.debt_for_share,
            ``DistressPreferredShares.full_exchange, ``DistressPreferredShares.ceases_at_value,
            ``DistressPreferredShares.returned_reduces],
          uses := ["R137", "R260"] },
        { id := "R262", kind := .law, title := "The Canadian journalism labour tax credit", citation := "ITA 125.6(1) \"qualifying journalism organization\", \"eligible newsroom employee\", \"qualifying labour expenditure\" (b), (2)(b)-(d), (2.1), (3)"
          statement := "A qualified Canadian journalism organization without a broadcasting licence (and Canadian-owned, if a " ++
            "corporation with share capital) is deemed to have paid tax of 35% of its qualifying labour expenditures " ++
            "for years before 2027 and 25% after (prorated by days for a year straddling 2027), less its Aid to " ++
            "Publishers funding. For each newsroom employee working at least 26 hours a week, employed for 40 " ++
            "consecutive weeks and spending at least 75% of their time on original written news, the expenditure is " ++
            "the lesser of $85,000 (prorated for a short year) and the salary less assistance. A partnership's credit " ++
            "goes to its eligible members by their specified proportions; the credit is itself assistance. Proven: at " ++
            "most $85,000 per employee, none for an ineligible employee, the credit within 35% of the expenditures, " ++
            "none for a non-qualifying organization, and a member's share within the credit."
          lean := [``JournalismLabourCredit.Organization.qualifying,
            ``JournalismLabourCredit.Employee.eligible, ``JournalismLabourCredit.Employee.expenditure,
            ``JournalismLabourCredit.Year.total, ``JournalismLabourCredit.credit,
            ``JournalismLabourCredit.memberShare, ``JournalismLabourCredit.expenditure_le,
            ``JournalismLabourCredit.ineligible, ``JournalismLabourCredit.credit_le,
            ``JournalismLabourCredit.not_qualifying, ``JournalismLabourCredit.share_le],
          uses := ["R180", "R199", "R261"] },
        { id := "R263", kind := .law, title := "Tax on dividend substitutes", citation := "ITA 183.1(1)-(7)"
          statement := "A public corporation, or a Canadian resident with openly traded shares (not a mutual fund corporation), " ++
            "pays 45% of any amount it or a non-arm's length person pays, directly or through another, as proceeds of " ++
            "disposition in place of dividends it would normally have paid, where a purpose was to let individual or " ++
            "non-resident shareholders take proceeds instead of dividends. A buyback premium over paid-up capital " ++
            "after a below-value stock dividend, and the part of a share's price paying for a declared unpaid " ++
            "dividend, are such substitutes; the shareholder's gain is then not eligible for the capital gains " ++
            "exemption. Proven: the tax within 45% of the proceeds, none without the purpose or for a mutual fund " ++
            "corporation, and at least 45% of the premium in the stock dividend case."
          lean := [``DividendSubstitutes.Corporation.subject, ``DividendSubstitutes.Payment.substitute,
            ``DividendSubstitutes.tax, ``DividendSubstitutes.exemptionDenied, ``DividendSubstitutes.tax_le,
            ``DividendSubstitutes.no_purpose, ``DividendSubstitutes.mutual_fund,
            ``DividendSubstitutes.premium],
          uses := ["R254", "R262"] },
        { id := "R264", kind := .law, title := "The zero-emission technology manufacturing deduction", citation := "ITA 125.2(1) \"zero-emission technology manufacturing profits\", (2)"
          statement := "A corporation's zero-emission technology manufacturing profits are its adjusted business income times " ++
            "its share of capital and labour costs in that manufacturing (all of it, if the share is at least 90%). " ++
            "It deducts from its tax 7.5% of the profits taxed at the general rate (the least of those profits, its " ++
            "adjusted business income less any small business amount, and its taxable income less that amount, its " ++
            "investment income and grossed-up foreign tax credits) and, for a CCPC, 4.5% of the rest up to its small " ++
            "business amount, for years beginning 2022 to 2031, the rates falling by a quarter each year to nil for " ++
            "years beginning after 2034. Proven: the profits within adjusted business income, all of it at 90%, the " ++
            "general-rate amount within the profits, the two amounts within the profits together, nothing at the " ++
            "small business rate for a non-CCPC, nothing after the phase-out, and at most 7.5% of the profits."
          lean := [``ZeroEmissionManufacturing.Facts.profits, ``ZeroEmissionManufacturing.rateA,
            ``ZeroEmissionManufacturing.rateC, ``ZeroEmissionManufacturing.Facts.sbd,
            ``ZeroEmissionManufacturing.Facts.b, ``ZeroEmissionManufacturing.Facts.d,
            ``ZeroEmissionManufacturing.deduction, ``ZeroEmissionManufacturing.profits_le,
            ``ZeroEmissionManufacturing.ninety, ``ZeroEmissionManufacturing.b_le,
            ``ZeroEmissionManufacturing.split_le, ``ZeroEmissionManufacturing.non_ccpc,
            ``ZeroEmissionManufacturing.expired, ``ZeroEmissionManufacturing.deduction_le],
          uses := ["R136", "R168", "R263"] },
        { id := "R265", kind := .law, title := "Offshore investment fund property", citation := "ITA 94.1(1), (2) \"designated cost\", (3)"
          statement := "A taxpayer holding an interest in a non-resident entity (not a controlled foreign affiliate or " ++
            "prescribed) that derives its value primarily from portfolio investments, where one of the main reasons " ++
            "was to earn that return with significantly less tax than if earned directly, includes each year the " ++
            "excess of its designated cost at each month end times 1/12 of the prescribed rate plus 2% over its " ++
            "income from the property (other than capital gains). The designated cost includes the amounts so " ++
            "included in earlier years. Proven: the inclusion within the imputed return, nil when the income " ++
            "distributed covers it, nil outside the section and for a controlled foreign affiliate, and earlier " ++
            "inclusions only raising the imputed return."
          lean := [``OffshoreInvestmentFunds.Property.applies, ``OffshoreInvestmentFunds.imputed,
            ``OffshoreInvestmentFunds.inclusion, ``OffshoreInvestmentFunds.run,
            ``OffshoreInvestmentFunds.inclusion_le, ``OffshoreInvestmentFunds.distributed,
            ``OffshoreInvestmentFunds.not_applies, ``OffshoreInvestmentFunds.cfa,
            ``OffshoreInvestmentFunds.imputed_mono],
          uses := ["R264"] },
        { id := "R266", kind := .law, title := "Livestock and bees in drought and flood regions", citation := "ITA 80.3(1) \"breeding herd\", (2) to (7)"
          statement := "A farmer in a prescribed drought or flood region whose breeding herd (or breeding bee stock) falls to " ++
            "85% or less over the year may deduct up to 30% of the net proceeds of breeding animals sold (less those " ++
            "bought), or 90% if it falls to 70% or less; heifers count in the herd only up to half the cows. The " ++
            "deferral comes back into income by election, and the rest in the first year beginning after the region " ++
            "stops being prescribed, on emigration or on death. A forced-destruction payment may be deferred a year. " ++
            "Proven: the deferral within 90% of the proceeds, nil without the reduction, outside a prescribed region " ++
            "or in the year of death, the herd within the animals, never more brought back than deferred, and all of " ++
            "it once the region ends."
          lean := [``LivestockDeferral.Herd.halves, ``LivestockDeferral.Year.reduced,
            ``LivestockDeferral.Year.rate, ``LivestockDeferral.Year.maxDeferral,
            ``LivestockDeferral.forcedMax, ``LivestockDeferral.recapture, ``LivestockDeferral.maxDeferral_le,
            ``LivestockDeferral.not_reduced, ``LivestockDeferral.excluded, ``LivestockDeferral.unprescribed,
            ``LivestockDeferral.halves_le, ``LivestockDeferral.recapture_le,
            ``LivestockDeferral.recapture_all],
          uses := ["R79", "R167", "R265"] },
        { id := "R267", kind := .law, title := "The Canada emergency wage subsidy", citation := "ITA 125.7(1) \"base percentage\", \"top-up percentage\", \"revenue reduction percentage\", (2), (2.01), (5)(a), (6), (9)-(9.2)"
          statement := "For each of twenty-eight four-week periods from March 2020 to May 2022, an employer whose revenue fell " ++
            "is deemed to have overpaid its tax. For the first four periods (revenue down 15%, then 30%) it gets for " ++
            "each employee and week the greater of 75% of pay up to $847 (nil if not at arm's length) and the least " ++
            "of pay, 75% of baseline pay and $847. Later it gets a base percentage (stepping down with the period and " ++
            "with the decline) plus a top-up for declines over 50%, times pay up to $1,129 (up to baseline pay if not " ++
            "at arm's length), with separate rules for employees on leave with pay, less the 10% subsidy and " ++
            "work-sharing benefits, plus employer contributions for those on leave. A lower decline is raised to the " ++
            "previous period's; public companies paying dividends to individuals get nothing. Proven: the base " ++
            "percentage at most 75% and the top-up at most 35%, both nil without a decline, the safe harbour never " ++
            "lowering the decline, at most $846.75 a week from (E + F) × G at a combined 75%, nil for a non-arm's " ++
            "length employee with no baseline, nil after dividends, never more than claimed, and only one of the wage " ++
            "and hiring subsidies."
          lean := [``WageSubsidy.reduction, ``WageSubsidy.specified, ``WageSubsidy.basePct,
            ``WageSubsidy.topUpPct, ``WageSubsidy.Period.rrp, ``WageSubsidy.Period.topUpRrp,
            ``WageSubsidy.Period.qualifies, ``WageSubsidy.Week.early, ``WageSubsidy.Week.later,
            ``WageSubsidy.Week.amount, ``WageSubsidy.Week.d, ``WageSubsidy.subsidy, ``WageSubsidy.choose,
            ``WageSubsidy.base_le, ``WageSubsidy.topUp_le, ``WageSubsidy.base_zero, ``WageSubsidy.topUp_zero,
            ``WageSubsidy.safe_harbour, ``WageSubsidy.later_le, ``WageSubsidy.non_arms_length,
            ``WageSubsidy.dividends, ``WageSubsidy.claimed_le, ``WageSubsidy.choose_one],
          uses := ["R180", "R262", "R266"] },
        { id := "R268", kind := .law, title := "The Canada emergency rent subsidy", citation := "ITA 125.7(1) \"rent subsidy percentage\", \"rent top-up percentage\", \"qualifying rent expense\", (2.1), (11)-(13)"
          statement := "From October 2020 to May 2022 a renter whose revenue fell is deemed to have overpaid its tax by its rent " ++
            "subsidy percentage (up to 65% until June 2021, then the wage subsidy's base and top-up percentages) of " ++
            "its qualifying rent expenses, up to $75,000 a property and $300,000 (later $1,000,000) shared among " ++
            "affiliated claimants, plus a top-up of up to 25% for each property closed by a public health order. " ++
            "Proven: the percentage at most 65% in the early periods, the expense at most $75,000, the top-up at most " ++
            "25%, the shared cap, nothing for an affiliate without an agreed share, no top-up without a base subsidy, " ++
            "and never more than claimed."
          lean := [``RentSubsidy.rentPct, ``RentSubsidy.Property.expense, ``RentSubsidy.Property.topUpPct,
            ``RentSubsidy.cap, ``RentSubsidy.Claim.d, ``RentSubsidy.Claim.a, ``RentSubsidy.Claim.b,
            ``RentSubsidy.subsidy, ``RentSubsidy.rentPct_le, ``RentSubsidy.rentPct_early,
            ``RentSubsidy.expense_le, ``RentSubsidy.topUp_le', ``RentSubsidy.d_le, ``RentSubsidy.no_share,
            ``RentSubsidy.no_topUp, ``RentSubsidy.claimed_le],
          uses := ["R267"] },
        { id := "R269", kind := .law, title := "The Canada recovery hiring program", citation := "ITA 125.7(1) \"qualifying recovery entity\", \"recovery wage subsidy rate\", \"total current period remuneration\", \"total base period remuneration\", (2.2), (9.2)"
          statement := "From June 2021 to May 2022 a CCPC (or a partnership mostly held by them, or another non-corporate " ++
            "employer) whose revenue fell (by more than 10% from July 2021) is deemed to have overpaid its tax by 50% " ++
            "(40% and 30% in September and October 2021) of the growth in its payroll over March 14 to April 10, " ++
            "2021, each week's pay counted up to $1,129 (up to baseline for a non-arm's length employee, nil on " ++
            "leave), only if larger than its wage subsidy. Proven: each week at most $1,129, the rate at most 50%, " ++
            "nothing without payroll growth, at most half the growth, and nothing for a non-CCPC corporation."
          lean := [``RecoveryHiring.rate, ``RecoveryHiring.counted, ``RecoveryHiring.total,
            ``RecoveryHiring.qualifies, ``RecoveryHiring.subsidy, ``RecoveryHiring.counted_le,
            ``RecoveryHiring.rate_le, ``RecoveryHiring.no_growth, ``RecoveryHiring.half,
            ``RecoveryHiring.non_ccpc],
          uses := ["R267", "R268"] },
        { id := "R270", kind := .law, title := "SIFT trusts and partnerships", citation := "ITA 122.1(1) \"non-portfolio property\", \"non-portfolio earnings\", \"real estate investment trust\", \"SIFT trust\"; 104(6)(b)(ii), (16); 122(1)(b), (3) \"taxable SIFT trust distributions\"; 197(1), (2); 96(1.11)"
          statement := "A Canadian resident trust or partnership whose units are listed and that holds a non-portfolio property " ++
            "(a large stake in a Canadian entity, mostly Canadian real or resource property, or property used in a " ++
            "Canadian business) is a SIFT, unless it is a REIT or an excluded subsidiary. A SIFT trust cannot deduct " ++
            "distributions to the extent of its non-portfolio earnings; those are taxed at the 15% net corporate rate " ++
            "plus the provincial SIFT rate, grossed up, and reach unitholders as taxable dividends pro rata. A SIFT " ++
            "partnership pays the same rate on the lesser of its income and its non-portfolio earnings, and its " ++
            "members receive the rest as a dividend. Proven: the 15% rate, no SIFT without a listing or a " ++
            "non-portfolio property, a REIT never a SIFT trust, the non-deductible amount the lesser of distributions " ++
            "and earnings, no unitholder's dividend above its distribution, taxable distributions within the amount " ++
            "taxable, ordinary trust tax without earnings, and the partnership's income split between members, tax " ++
            "and dividend."
          lean := [``SiftEntities.netCorporateRate, ``SiftEntities.Holding.nonPortfolio,
            ``SiftEntities.Entity.holdsNonPortfolio, ``SiftEntities.ReitFacts.reit,
            ``SiftEntities.Entity.siftTrust, ``SiftEntities.Entity.siftPartnership,
            ``SiftEntities.Earnings.amount, ``SiftEntities.Trust.nonDeductible,
            ``SiftEntities.Trust.deduction, ``SiftEntities.Trust.dividends,
            ``SiftEntities.Trust.taxableDistributions, ``SiftEntities.Trust.tax,
            ``SiftEntities.Partnership.taxable, ``SiftEntities.Partnership.tax,
            ``SiftEntities.Partnership.dividend, ``SiftEntities.Partnership.allocable,
            ``SiftEntities.netCorporateRate_eq, ``SiftEntities.unlisted, ``SiftEntities.portfolio,
            ``SiftEntities.reit, ``SiftEntities.nonDeductible_eq, ``SiftEntities.deduction_eq,
            ``SiftEntities.dividend_le, ``SiftEntities.taxableDistributions_le, ``SiftEntities.no_earnings,
            ``SiftEntities.partnership_taxable_le, ``SiftEntities.partnership_conserved],
          uses := ["R91", "R163", "R269"] },
        { id := "R271", kind := .law, title := "Weak currency debt", citation := "ITA 20.3(1) \"weak currency debt\", (2) to (4)"
          statement := "A debt of over $500,000 in a high-interest foreign currency, used to earn income in another currency, at " ++
            "a rate more than two points above an equivalent debt in that currency, is a weak currency debt. Interest " ++
            "is deductible only up to what the equivalent debt would bear; the denied interest is treated as paid to " ++
            "settle the debt, and the foreign exchange gain or loss on settlement is business or property income. " ++
            "Hedges adjust the amounts paid. Proven: the deduction within the interest and within the equivalent " ++
            "interest, full deduction for a narrow spread, a small series or a financial institution, each period's " ++
            "interest split between deduction and denial, and over the life of the debt the deductions less the " ++
            "foreign exchange gain equal the whole cost of the borrowing."
          lean := [``WeakCurrencyDebt.Debt.weak, ``WeakCurrencyDebt.Debt.applies,
            ``WeakCurrencyDebt.Period.hedged, ``WeakCurrencyDebt.deduction, ``WeakCurrencyDebt.denied,
            ``WeakCurrencyDebt.fxGain, ``WeakCurrencyDebt.deduction_le,
            ``WeakCurrencyDebt.deduction_le_equivalent, ``WeakCurrencyDebt.not_weak, ``WeakCurrencyDebt.split,
            ``WeakCurrencyDebt.conserved],
          uses := ["R49", "R225", "R270"] },
        { id := "R272", kind := .law, title := "Employee life and health trusts", citation := "ITA 144.1(2) to (8)"
          statement := "A trust providing designated employee benefits to employees and their families is an employee life and " ++
            "health trust if its terms restrict its purpose, beneficiaries, wind-up and employer rights, have no " ++
            "majority of non-arm's length trustees, and either include a broad class (at least 25% of employees, at " ++
            "least 75% of them not key employees) or cap key employees' health benefits at $2,500 per covered person. " ++
            "An employer deducts contributions as they fund the year's (or earlier years') premiums and benefits, " ++
            "prefunded amounts in the later year whose benefits they fund, and fixed-formula negotiated contributions " ++
            "as required, never more in total than contributed. Proven: each year's deduction within the " ++
            "contributions not yet deducted and (outside (6)) within the benefits funded, the total deducted within " ++
            "the total contributed, and the full-year key employee cap."
          lean := [``EmployeeHealthTrusts.Terms.broadClass, ``EmployeeHealthTrusts.keyCap,
            ``EmployeeHealthTrusts.Terms.elht, ``EmployeeHealthTrusts.trustMayDeduct,
            ``EmployeeHealthTrusts.deduction, ``EmployeeHealthTrusts.run, ``EmployeeHealthTrusts.deduction_le,
            ``EmployeeHealthTrusts.deduction_le_benefits, ``EmployeeHealthTrusts.total_le,
            ``EmployeeHealthTrusts.keyCap_full],
          uses := ["R244", "R271"] },
        { id := "R273", kind := .law, title := "Investments in non-resident commercial trusts", citation := "ITA 94.2(1) to (5)"
          statement := "A Canadian resident beneficiary (or mutual fund, or controlled foreign affiliate) that, with non-arm's " ++
            "length persons, holds at least 10% by value of a class of fixed interests in a foreign commercial trust, " ++
            "or has contributed restricted property to it, is treated for the foreign affiliate rules as holding " ++
            "shares of a controlled non-resident corporation: 100 shares for each class, held in proportion to value. " ++
            "The trust's FAPI is reduced by the income payable to its beneficiaries before it is attributed. Proven: " ++
            "outside the section below 10% without restricted property and for non-commercial trusts, at most 100 " ++
            "deemed shares, the FAPI and payable income together the whole, nothing attributed when all is " ++
            "distributed, and the inclusion within the FAPI."
          lean := [``CommercialTrusts.FixedClass.tenPercent, ``CommercialTrusts.Facts.applies,
            ``CommercialTrusts.Facts.controlled, ``CommercialTrusts.FixedClass.shares,
            ``CommercialTrusts.Year.adjusted, ``CommercialTrusts.inclusion, ``CommercialTrusts.below_ten,
            ``CommercialTrusts.noncommercial, ``CommercialTrusts.shares_le, ``CommercialTrusts.adjusted_add,
            ``CommercialTrusts.distributed, ``CommercialTrusts.inclusion_le],
          uses := ["R173", "R265", "R272"] },
        { id := "R274", kind := .law, title := "Transferee liability for a transferor's tax", citation := "ITA 160(1)(d), (e), (3), (4), (5); 160.01(2), (3)"
          statement := "A person who receives property from a spouse, a minor or a non-arm's length person (including one made " ++
            "non-arm's length in a series to avoid this rule) is jointly liable for the transferor's tax debts for " ++
            "the year of transfer and earlier (and later debts the transfer was meant to avoid) up to the shortfall " ++
            "of the consideration below the property's value, measured with the consideration at its lowest value in " ++
            "the series. A transfer on marriage breakdown is excepted. The transferor's payments relieve the " ++
            "transferee only once its debt falls below the joint amount. A planner of section 160 avoidance is liable " ++
            "to a penalty of the lesser of half the amount sought to be avoided and $100,000 plus its fees. Proven: " ++
            "the liability within the debts and within the shortfall, nil at arm's length without avoidance, for fair " ++
            "value and on separation, the series value never lowering the shortfall, the transferor's partial " ++
            "payments not reducing the joint amount, and the penalty limits."
          lean := [``TransfereeLiability.Transfer.covered, ``TransfereeLiability.Transfer.excess,
            ``TransfereeLiability.Transfer.debts, ``TransfereeLiability.Transfer.liability,
            ``TransfereeLiability.Transfer.attributed, ``TransfereeLiability.remaining,
            ``TransfereeLiability.penalty, ``TransfereeLiability.liability_le_debts,
            ``TransfereeLiability.liability_le_excess, ``TransfereeLiability.arms_length,
            ``TransfereeLiability.fair_value, ``TransfereeLiability.separation,
            ``TransfereeLiability.series_ge, ``TransfereeLiability.transferor_payment,
            ``TransfereeLiability.penalty_le],
          uses := ["R21", "R176", "R273"] },
        { id := "R275", kind := .law, title := "Repaying the wage subsidy for executive pay and dividends", citation := "ITA 125.7(1) \"executive compensation repayment amount\", \"executive remuneration\", (14), (14.1)"
          statement := "A listed company (or one it controls) must repay wage subsidy for the 17th to 23rd periods up to the " ++
            "rise in its named executive officers' pay from 2019 to 2021, and for later periods up to the further " ++
            "rise to 2022 (or, if greater, the taxable dividends it paid to individual shareholders), shared within " ++
            "the group by a filed agreement. Refunds are deemed excess refunds, the latest first, until the amount is " ++
            "reached. Proven: the repayments total the lesser of the refunds and the amount, nothing for a private " ++
            "company or without a rise in executive pay, and never more than the rise or the subsidies."
          lean := [``ExecutiveCompensation.Facts.b17, ``ExecutiveCompensation.Facts.b24,
            ``ExecutiveCompensation.Facts.amount17, ``ExecutiveCompensation.Facts.amount24,
            ``ExecutiveCompensation.Facts.limit24, ``ExecutiveCompensation.excess,
            ``ExecutiveCompensation.total, ``ExecutiveCompensation.not_public,
            ``ExecutiveCompensation.no_increase, ``ExecutiveCompensation.amount17_le],
          uses := ["R267", "R274"] },
        { id := "R276", kind := .law, title := "The tax on life insurers' investment income", citation := "ITA 211(1) \"net interest rate\", \"taxable life insurance policy\"; 211.1(1) to (4); 211.3"
          statement := "A life insurer pays 15% of the investment income it is deemed to earn on behalf of holders of taxable " ++
            "life insurance policies: 55% of the five-year average long bond yield (65% of the excess over the " ++
            "guaranteed rate, at least 4%, for benefits guaranteed in 1988) times the average policy reserves, plus " ++
            "the bond yield times the average Reg. 1401(1)(c.1) amounts, less the accrued income already taxed to " ++
            "policyholders, with losses carried forward 20 years and short years prorated, paid in monthly " ++
            "instalments. Proven: the guaranteed-benefit rate at most 65% of the yield above 4%, the ordinary rate " ++
            "55%, the phase-in at most 50%, a full year unprorated, no tax in a loss year, and each instalment within " ++
            "a twelfth of last year's annualized tax."
          lean := [``LifeInvestmentIncome.netInterestRate, ``LifeInvestmentIncome.phaseIn,
            ``LifeInvestmentIncome.Year.prorate, ``LifeInvestmentIncome.Year.a, ``LifeInvestmentIncome.Year.d,
            ``LifeInvestmentIncome.Year.c, ``LifeInvestmentIncome.Year.income, ``LifeInvestmentIncome.run,
            ``LifeInvestmentIncome.annualized, ``LifeInvestmentIncome.instalment,
            ``LifeInvestmentIncome.guaranteed_le, ``LifeInvestmentIncome.ordinary,
            ``LifeInvestmentIncome.phaseIn_le, ``LifeInvestmentIncome.full_year,
            ``LifeInvestmentIncome.loss_year, ``LifeInvestmentIncome.instalment_le],
          uses := ["R249", "R253", "R275"] },
        { id := "R277", kind := .law, title := "Demutualization of insurance corporations", citation := "ITA 139.1(1) \"conversion benefit\", \"taxable conversion benefit\", \"specified insurance benefit\", (3)(b), (4), (6), (9), (10), (14), (16)-(18)"
          statement := "When a mutual insurer converts to a stock company, policyholders' ownership rights are disposed of at no " ++
            "gain or loss; shares of the insurer or its holding corporation received for them cost nil and are not " ++
            "taxed now; any other benefit (cash, policy enhancements, premium reductions valued at their present " ++
            "value) is a dividend from the insurer, costing its value, and an insurance benefit is also a premium " ++
            "paid to the insurer. A group policyholder passing benefits on to the individuals covered shifts the " ++
            "dividend to them, or adds the payment to the cost of its tax-free shares. The insurer's paid-up capital " ++
            "excludes the increase, and a widely held, mostly liquid holding corporation does not acquire control. " ++
            "Proven: shares bring no dividend and nil cost, the dividend split between stakeholder and individuals " ++
            "without doubling, matching deemed premiums, the present value within the reductions, the paid-up capital " ++
            "increase ground out, and a controlled holding corporation acquiring control."
          lean := [``Demutualization.Kind.taxable, ``Demutualization.Kind.specified,
            ``Demutualization.presentValue, ``Demutualization.Benefit.dividend,
            ``Demutualization.Benefit.individualDividends, ``Demutualization.Benefit.cost,
            ``Demutualization.Benefit.insurerPremium, ``Demutualization.sharePayment,
            ``Demutualization.paidUpCapital, ``Demutualization.Holding.noAcquisition,
            ``Demutualization.shares, ``Demutualization.split, ``Demutualization.premiums_match,
            ``Demutualization.presentValue_le, ``Demutualization.no_increase,
            ``Demutualization.controlled_holding],
          uses := ["R109", "R276"] },
        { id := "R278", kind := .law, title := "Taxable income earned in a province", citation := "ITA 124(1), (4); ITR 400(2), 402(1)-(4), (6), 403, 404, 406, 407, 409, 411, 413"
          statement := "A corporation's 10% abatement applies to its taxable income earned in a province, allocated among the " ++
            "provinces where it has permanent establishments: all of it where it has establishments in only one, none " ++
            "where it has none, and otherwise half in proportion to gross revenue and half in proportion to salaries " ++
            "and wages (only one if the other total is nil). Sales go to the establishment in the destination " ++
            "province, else to the negotiator's, and exports to a country with no establishment go where the goods " ++
            "were made; partnership revenue and wages count by the partner's share. Insurers, banks, railways, " ++
            "airlines, carriers and pipelines use their own formulas. Proven: nothing allocated without an " ++
            "establishment, everything with only one, no place over the total, and the bank and airline formulas " ++
            "within the total."
          lean := [``ProvincialAllocation.share, ``ProvincialAllocation.Establishment,
            ``ProvincialAllocation.totalRevenue, ``ProvincialAllocation.totalWages,
            ``ProvincialAllocation.allocate, ``ProvincialAllocation.abatement, ``ProvincialAllocation.Sale,
            ``ProvincialAllocation.attributeSale, ``ProvincialAllocation.partnershipShare,
            ``ProvincialAllocation.insurer, ``ProvincialAllocation.bank, ``ProvincialAllocation.halves,
            ``ProvincialAllocation.airline, ``ProvincialAllocation.share_le, ``ProvincialAllocation.none_here,
            ``ProvincialAllocation.only_here, ``ProvincialAllocation.allocate_le,
            ``ProvincialAllocation.bank_le, ``ProvincialAllocation.airline_le],
          uses := ["R44", "R277"] },
        { id := "R279", kind := .law, title := "Income earned in a province by an individual", citation := "ITA 120(1), (2), (4); ITR 2601(1)-(4), 2602, 2603(1)-(3), 2604, 2605, 2606(1), 2607"
          statement := "An individual's income is earned in the province where they reside on the last day of the year, except " ++
            "business income allocated to permanent establishments in other provinces or countries: all of a " ++
            "business's income where its establishments are all in one place, none where it has none, and otherwise " ++
            "half by gross revenue (miles, for truckers and bus operators) and half by wages, each business " ++
            "separately, prorated if the total exceeds income. A non-resident's employment and business income in " ++
            "each province is prorated to their taxable income earned in Canada. Income not earned in a province " ++
            "bears a 48% federal surtax; income earned in Quebec gives a 3% deemed payment. Proven: all income at " ++
            "home and no surtax when every establishment is there, the prorated amount within the allocation, and the " ++
            "surtax and deemed payment within 48% and 3% of the tax."
          lean := [``IndividualAllocation.Business, ``IndividualAllocation.rawIn,
            ``IndividualAllocation.places, ``IndividualAllocation.rawTotal, ``IndividualAllocation.earnedIn,
            ``IndividualAllocation.onlyAtHome, ``IndividualAllocation.incomeIn,
            ``IndividualAllocation.inProvinces, ``IndividualAllocation.surtax,
            ``IndividualAllocation.schoolingCredit, ``IndividualAllocation.nonResidentRaw,
            ``IndividualAllocation.nonResidentIn, ``IndividualAllocation.earnedIn_le,
            ``IndividualAllocation.at_home, ``IndividualAllocation.no_surtax,
            ``IndividualAllocation.surtax_le, ``IndividualAllocation.schoolingCredit_le],
          uses := ["R41", "R278"] },
        { id := "R280", kind := .law, title := "Deemed acquisition of control: attribute trading", citation := "ITA 256.1(1) \"attribute trading restriction\", \"specified provision\", (2)-(6)"
          statement := "A person or group that comes to hold shares worth more than 75% of a corporation's equity, having held " ++
            "no more than 75% immediately before, without controlling it, where one of the main reasons for not " ++
            "controlling it is to avoid the loss and tax-attribute restrictions, is deemed to acquire control of it " ++
            "and of each corporation it controls, and those corporations are deemed unrelated to and unaffiliated " ++
            "with their former relations while the 75% threshold is met. Rights to acquire shares are deemed " ++
            "exercised, transactions to stay under 75% are disregarded, and nil-value shares are valued on a deemed " ++
            "$100,000 of net assets and income. Control acquired in a series mainly to avoid those restrictions " ++
            "triggers them even if otherwise excepted. Proven: no deemed acquisition with control, at or below 75%, " ++
            "above 75% before, or without the avoidance purpose; the corporation itself always caught; and the " ++
            "relations restored once the threshold is no longer met."
          lean := [``AttributeTrading.Holding, ``AttributeTrading.Facts, ``AttributeTrading.values,
            ``AttributeTrading.over, ``AttributeTrading.applies, ``AttributeTrading.deemedAcquired,
            ``AttributeTrading.deemedUnrelated, ``AttributeTrading.sixApplies, ``AttributeTrading.restricted,
            ``AttributeTrading.controlled_no, ``AttributeTrading.already_over, ``AttributeTrading.not_over,
            ``AttributeTrading.no_avoidance, ``AttributeTrading.self_caught,
            ``AttributeTrading.relation_restored, ``AttributeTrading.restricted_of_applies],
          uses := ["R20", "R109", "R279"] },
        { id := "R281", kind := .law, title := "Amounts deemed paid to non-residents", citation := "ITA 214(1), (3)(a), (e), (f), (3.1), (6)-(10), (14), (15)"
          statement := "For Part XIII, a shareholder benefit to a non-resident is a dividend, a mortgage investment corporation " ++
            "dividend is interest, and trust income is paid on the earliest of payment, 90 days after the trust's " ++
            "year end and an emigration year end. Guarantee, standby and restructuring fees are interest. When a " ++
            "non-resident sells or redeems a Canadian-issued debt to a resident, the accrued interest and, unless it " ++
            "is an excluded obligation (issued at 97% or more with a yield no more than 4/3 of its coupon, public " ++
            "issue or fully exempt), the discount over the issue price are deemed interest; a round trip from a " ++
            "resident measures the gain from the earlier price; and a non-resident who bought from a resident is " ++
            "liable only for the days it held. Proven: benefits are dividends and fees interest, trust income deemed " ++
            "paid by 90 days after the year end, no discount on excluded obligations or without a gain, nothing " ++
            "between non-residents, and the liable part within the tax."
          lean := [``DeemedPayments.Inclusion, ``DeemedPayments.deemedKind, ``DeemedPayments.deemedPayment,
            ``DeemedPayments.trustPaymentDay, ``DeemedPayments.Obligation,
            ``DeemedPayments.Obligation.excluded8c, ``DeemedPayments.Obligation.excluded,
            ``DeemedPayments.Transfer, ``DeemedPayments.Transfer.six, ``DeemedPayments.Transfer.seven,
            ``DeemedPayments.Transfer.deemedInterest, ``DeemedPayments.Transfer.liablePart,
            ``DeemedPayments.benefit_dividend, ``DeemedPayments.fees_interest, ``DeemedPayments.trust_day_le,
            ``DeemedPayments.excluded_no_discount, ``DeemedPayments.no_gain,
            ``DeemedPayments.between_nonresidents, ``DeemedPayments.liablePart_le],
          uses := ["R82", "R280"] },
        { id := "R282", kind := .law, title := "Excluded dividends, substantial interest, and transfers of Part VI.1 tax", citation := "ITA 191(1) \"excluded dividend\", (2)-(6); 191.3(1), (1.1)"
          statement := "Part VI.1 and Part IV.1 do not reach a dividend to a shareholder with a substantial interest in the " ++
            "payer (related to it, or holding with related persons 25% of the votes and value, and 25% of the common " ++
            "value or of each class), unless the interest was acquired mainly to avoid the tax, nor one paid by a " ++
            "financial intermediary, private holding or mortgage investment corporation, nor a capital gains " ++
            "dividend. A redemption dividend on a share whose specified redemption amount did not exceed the value it " ++
            "was issued for (an estate freeze share) is excluded, and deductible despite 112(2.1), up to that amount. " ++
            "A related corporation may take on another's Part VI.1 tax by agreement. Proven: relatedness gives a " ++
            "substantial interest, avoidance removes it, mortgage investment corporation dividends excluded, a " ++
            "redemption at the specified amount fully covered and one above the issue value not, and transfers " ++
            "conserving the tax."
          lean := [``ExcludedDividends.Share, ``ExcludedDividends.Holder, ``ExcludedDividends.ownershipTest,
            ``ExcludedDividends.substantialInterest, ``ExcludedDividends.Payer, ``ExcludedDividends.excluded,
            ``ExcludedDividends.Specified, ``ExcludedDividends.Specified.covered,
            ``ExcludedDividends.Specified.excludedPart, ``ExcludedDividends.Specified.deductiblePart,
            ``ExcludedDividends.memberDividend, ``ExcludedDividends.transferorTax,
            ``ExcludedDividends.transfereeTax, ``ExcludedDividends.related_substantial,
            ``ExcludedDividends.avoidance_none, ``ExcludedDividends.mic_excluded,
            ``ExcludedDividends.covered_le, ``ExcludedDividends.covered_all, ``ExcludedDividends.over_value,
            ``ExcludedDividends.transfer_conserved],
          uses := ["R156", "R281"] },
        { id := "R283", kind := .law, title := "Farm and fishing property passed to a child", citation := "ITA 70(9), (9.01), (9.2), (9.21), (10) \"child\", \"interest in a family farm or fishing partnership\", \"share of the capital stock of a family farm or fishing corporation\"; 73(3), (3.1), (4), (4.1)"
          statement := "Farmland, farm or fishing depreciable property, family farm or fishing corporation shares and family " ++
            "farm or fishing partnership interests pass to a child (including a grandchild, a child's spouse or a " ++
            "dependant) resident in Canada without the deemed disposition at fair market value: on death, at adjusted " ++
            "cost base (or the lesser of capital cost and the property's share of the class's undepreciated capital " ++
            "cost), a partnership interest not disposed of at all, or at an elected amount between that and fair " ++
            "market value; during life, at the actual price but no less than the lesser and no more than the greater " ++
            "of cost and value, an elected gift of a partnership interest passing at cost. The child takes the same " ++
            "cost and keeps the capital cost of depreciable property. Proven: the designated or actual amount clamped " ++
            "to the range and unchanged within it, depreciable proceeds within capital cost, no gain without an " ++
            "election, fair market value for a non-child, and no disposition on an elected partnership gift."
          lean := [``FarmFishingRollover.Relation, ``FarmFishingRollover.Kind, ``FarmFishingRollover.Transfer,
            ``FarmFishingRollover.depreciableAmount, ``FarmFishingRollover.Kind.floor,
            ``FarmFishingRollover.clamp, ``FarmFishingRollover.deathApplies,
            ``FarmFishingRollover.deathProceeds, ``FarmFishingRollover.lifetimeApplies,
            ``FarmFishingRollover.lifetimeProceeds, ``FarmFishingRollover.childCost,
            ``FarmFishingRollover.childCapitalCost, ``FarmFishingRollover.gain,
            ``FarmFishingRollover.clamp_ge, ``FarmFishingRollover.clamp_le,
            ``FarmFishingRollover.clamp_within, ``FarmFishingRollover.depreciableAmount_le,
            ``FarmFishingRollover.no_gain, ``FarmFishingRollover.not_child,
            ``FarmFishingRollover.partnership_gift],
          uses := ["R14", "R19", "R282"] },
        { id := "R284", kind := .law, title := "Back-to-back arrangements under Part XIII", citation := "ITA 212(3.1)-(3.7), (3.8) \"relevant funder\", \"relevant funding arrangement\", \"ultimate funder\", (3.9), (3.91), (3.94)"
          statement := "Interest paid to an intermediary (such as an arm's length bank) whose funding is linked to a loan, " ++
            "deposit, specified right, linked shares or a linked royalty of an ultimate funder taxed more heavily is " ++
            "deemed paid to the ultimate funder, in proportion to the average funding traced to it over the average " ++
            "debt and to the rate difference, once the intermediary's linked arrangements reach 25% of the debt; " ++
            "ultimate funders may elect to route it all to one taxed at least as heavily. Over-funded relevant " ++
            "funders are scaled, shared arrangements split, and linked shares or royalties treated as debt. Rents and " ++
            "royalties paid through a linked sublicence to a related (or, for avoidance, unrelated) ultimate licensor " ++
            "are deemed paid to it the same way. Proven: no deemed interest for a related Canadian lender, without " ++
            "linkage, or without a higher rate, the deemed interest within the interest paid when the traced funding " ++
            "is within the debt, scaling never increasing an amount, and no royalty deemed without linkage."
          lean := [``BackToBack.avg, ``BackToBack.Funder, ``BackToBack.Interest,
            ``BackToBack.Interest.twentyFive, ``BackToBack.Interest.applies, ``BackToBack.Interest.c,
            ``BackToBack.Interest.deemed, ``BackToBack.Interest.deemedAll, ``BackToBack.elect,
            ``BackToBack.scaled, ``BackToBack.split, ``BackToBack.characterDebt, ``BackToBack.Licensor,
            ``BackToBack.Royalty, ``BackToBack.Royalty.applies, ``BackToBack.Royalty.deemed,
            ``BackToBack.resident_related, ``BackToBack.not_linked, ``BackToBack.same_rate,
            ``BackToBack.deemed_le, ``BackToBack.scaled_le, ``BackToBack.royalty_not_linked],
          uses := ["R82", "R281", "R283"] },
        { id := "R285", kind := .law, title := "Stapled securities", citation := "ITA 18.3(1) \"security\", \"stapled security\", \"subsidiary\", (2), (3); 12.6(2), (3)"
          statement := "A security that must be transferred with, or trades under one symbol with, a reference security, either " ++
            "of them publicly traded, is stapled where both are of one corporation, SIFT trust or SIFT partnership, " ++
            "of two entities one the other's subsidiary (more than 10% of equity value, through chains) with either a " ++
            "corporation or SIFT, or of two entities either of which is a REIT or a REIT's subsidiary. Interest on a " ++
            "stapled liability is not deductible unless every reference security is a liability, and where a security " ++
            "of the payer's group is stapled to a REIT group security, amounts paid to the REIT group (or on " ++
            "condition of such a payment) are not deductible. On re-stapling, amounts deducted since destapling that " ++
            "would have been denied are included in income. Proven: unlisted securities are not stapled, debt-only " ++
            "staples and shares leave interest deductible, and the recapture within the amounts deducted."
          lean := [``StapledSecurities.EntityKind, ``StapledSecurities.Entity, ``StapledSecurities.Holding,
            ``StapledSecurities.World, ``StapledSecurities.World.direct,
            ``StapledSecurities.World.subsidiaries, ``StapledSecurities.World.reitOrSub,
            ``StapledSecurities.SecurityKind, ``StapledSecurities.Security, ``StapledSecurities.Staple,
            ``StapledSecurities.stapledTo, ``StapledSecurities.Staple.stapled,
            ``StapledSecurities.interestDenied, ``StapledSecurities.paymentDenied,
            ``StapledSecurities.recapture, ``StapledSecurities.unlisted, ``StapledSecurities.all_debt,
            ``StapledSecurities.share_no_interest, ``StapledSecurities.recapture_le],
          uses := ["R270", "R284"] },
        { id := "R286", kind := .law, title := "Labour requirements and partnership allocations for the clean economy credits", citation := "ITA 127.46(1) \"reduced tax credit rate\", (2)-(16); 127.47(2), (3), (4.1)"
          statement := "The CCUS, clean technology, clean hydrogen and clean electricity credits are 10 points lower unless the " ++
            "claimant elects to pay covered workers prevailing wages and to have registered Red Seal apprentices work " ++
            "10% of Red Seal hours (or the most a law or agreement allows, with job postings deeming hours met). " ++
            "Electing and falling short adds $20 a day for each underpaid worker and $50 for each apprentice hour " ++
            "short; a knowing or grossly negligent failure instead denies the regular rate and costs half the credit " ++
            "difference; a notified underpayment must be topped up with interest or attract a 120% penalty. Class " ++
            "43.1(d)(i) and 56 property is outside these rules. A partner's credit is the reasonable share, a limited " ++
            "partner's capped at its at-risk amount, and no member takes two credits on one property except CCUS with " ++
            "clean hydrogen. Proven: no election means the reduced rate and no additions, excluded property the " ++
            "regular rate, gross negligence displacing the daily and hourly amounts, required apprentice hours within " ++
            "10%, and a limited partner's credit within its at-risk amount."
          lean := [``LabourRequirements.Worker, ``LabourRequirements.Worker.topUp, ``LabourRequirements.Site,
            ``LabourRequirements.Claim, ``LabourRequirements.Site.required,
            ``LabourRequirements.Site.shortfall, ``LabourRequirements.Claim.applies,
            ``LabourRequirements.Claim.negligent, ``LabourRequirements.Claim.credit,
            ``LabourRequirements.Claim.wageTax, ``LabourRequirements.Claim.apprenticeTax,
            ``LabourRequirements.Claim.negligencePenalty, ``LabourRequirements.Claim.topUpPenalty,
            ``LabourRequirements.Credit, ``LabourRequirements.memberCredit,
            ``LabourRequirements.allowedCombination, ``LabourRequirements.not_elected,
            ``LabourRequirements.excluded_regular, ``LabourRequirements.negligent_no_daily,
            ``LabourRequirements.shortfall_zero, ``LabourRequirements.required_le,
            ``LabourRequirements.limited_capped, ``LabourRequirements.two_clean_tech_denied],
          uses := ["R200", "R285"] },
        { id := "R287", kind := .law, title := "CCUS credit recovery on dispositions, outages and reporting", citation := "ITA 211.92(1) \"actual eligible use percentage\", \"first project period\", (5)-(16); 211.93(1), (4), (5), (7)"
          statement := "A CCUS project's actual eligible use percentage is the share of captured carbon stored or used in " ++
            "eligible uses, ignoring time lost to accepted extraordinary circumstances or inoperation (and nothing is " ++
            "recovered if they took substantially the whole period); until the annual carbon reports are filed it is " ++
            "nil. The refurbishment credit is recovered like the development credit. Disposing of or exporting " ++
            "credited property during the review period recovers the credit in proportion to the proceeds (or value, " ++
            "if not at arm's length) over capital cost, less earlier recovery, unless the project is sold under a " ++
            "joint election. Partnerships' recovery flows to members, a former member's capped at the credits it " ++
            "received. Missing knowledge sharing reports cost $2,000,000; missing climate disclosure, 4% of the " ++
            "credits up to $1,000,000. Proven: the percentage within 100%, nil without reports, nothing recovered for " ++
            "a wholly affected period or an elected sale, proceeds capped at capital cost, the disclosure penalty " ++
            "within $1,000,000, and a former member's share within its credits."
          lean := [``CcusRecovery.Segment, ``CcusRecovery.actualBp, ``CcusRecovery.Period,
            ``CcusRecovery.Period.actual, ``CcusRecovery.Period.recovery, ``CcusRecovery.firstPeriodEnd,
            ``CcusRecovery.periodEnds, ``CcusRecovery.Disposal, ``CcusRecovery.Disposal.c,
            ``CcusRecovery.Disposal.tax, ``CcusRecovery.memberTax, ``CcusRecovery.knowledgePenalty,
            ``CcusRecovery.disclosurePenalty, ``CcusRecovery.actualBp_le, ``CcusRecovery.no_reports,
            ``CcusRecovery.whole_period, ``CcusRecovery.elected_none, ``CcusRecovery.c_le,
            ``CcusRecovery.disclosure_le, ``CcusRecovery.former_capped],
          uses := ["R202", "R286"] },
        { id := "R288", kind := .law, title := "Thin capitalization: trusts, non-residents, back-to-back loans and partnerships", citation := "ITA 18(4); 18(5) \"equity amount\" (b), (c), \"outstanding debts to specified non-residents\", \"specified beneficiary\", \"specified shareholder\"; 18(5.1)-(8); 12(1)(l.1)"
          statement := "Thin capitalization reaches trusts (equity: specified non-resident beneficiaries' contributions and " ++
            "tax-paid earnings less non-income distributions to them) and non-resident corporations and trusts (40% " ++
            "of Canadian business property cost less related debts). Specified shareholders and beneficiaries hold " ++
            "25% with related persons and rights, unless only safeguarding a loan; debts to a non-resident insurer's " ++
            "designated property, an authorized foreign bank's Canadian business, or funding a pertinent loan do not " ++
            "count. A loan through an arm's length intermediary backed by a linked debt to a specified non-resident " ++
            "reaching 25% is treated, in proportion, as owed to that non-resident, with its interest. Partners owe " ++
            "their specified proportion of partnership debts and include the denied share of partnership interest, " ++
            "less related FAPI; interest denied on a controlled foreign affiliate's loan is deductible against FAPI " ++
            "in respect of it. Proven: nothing denied within 1.5 times equity, the denial within the interest, " ++
            "safeguarding shareholders excluded, the deemed debt within the intermediary debt and nil when the rule " ++
            "does not apply, the FAPI relief within the denial, and only non-resident lenders counting."
          lean := [``ThinCapExtensions.quarter, ``ThinCapExtensions.specifiedShareholder,
            ``ThinCapExtensions.specifiedBeneficiary, ``ThinCapExtensions.Lender,
            ``ThinCapExtensions.Lender.counts, ``ThinCapExtensions.trustEquity,
            ``ThinCapExtensions.nonResidentEquity, ``ThinCapExtensions.denied, ``ThinCapExtensions.cfaRelief,
            ``ThinCapExtensions.BackToBack, ``ThinCapExtensions.BackToBack.total,
            ``ThinCapExtensions.BackToBack.applies, ``ThinCapExtensions.BackToBack.deemedDebt,
            ``ThinCapExtensions.deemedInterest, ``ThinCapExtensions.debtAmount,
            ``ThinCapExtensions.partnershipInclusion, ``ThinCapExtensions.within_ratio,
            ``ThinCapExtensions.denied_le, ``ThinCapExtensions.safeguard_not_specified,
            ``ThinCapExtensions.not_applies_zero, ``ThinCapExtensions.deemed_le_intermediary,
            ``ThinCapExtensions.cfaRelief_le, ``ThinCapExtensions.nonResident_lender_only],
          uses := ["R81", "R284", "R287"] },
        { id := "R289", kind := .law, title := "Qualified small business corporation shares: holding, relatedness and valuation rules", citation := "ITA 110.6(14)-(16)"
          statement := "For qualified small business corporation shares, identical shares leave in the order acquired; trusts " ++
            "are related to their beneficiaries (and, on disposing of shares, to a transferor all of whose " ++
            "beneficiaries are related to), partnerships to their members, and a corporation to a person it pays all " ++
            "or substantially all in common shares. Shares issued after June 13, 1988 are deemed owned before issue " ++
            "by an unrelated person, so they fail the 24-month test, unless issued for other shares, for all or " ++
            "substantially all of an active business's assets (or such a partnership interest), or as a stock " ++
            "dividend. On death, a share failing only the holding test qualifies if it qualified in the prior 12 " ++
            "months. A corporate-owned life insurance policy on a shareholder counts at its cash surrender value, and " ++
            "proceeds used to redeem the deceased's shares count at no more than that during the window; shares and " ++
            "debt of a corporation connected only in the qualified-share sense are nil. Proven: FIFO takes no more " ++
            "than the disposition, rollover issues keep the holding test, cash issues within 24 months fail, the " ++
            "policy counts at cash surrender value before death, and connected holdings are nil."
          lean := [``QsbcRules.monthIndex, ``QsbcRules.held24, ``QsbcRules.fifo, ``QsbcRules.Issue,
            ``QsbcRules.deemedUnrelatedBefore, ``QsbcRules.holdingTest, ``QsbcRules.Relation,
            ``QsbcRules.Relation.holds, ``QsbcRules.onDeath, ``QsbcRules.policyValue,
            ``QsbcRules.connectedValue, ``QsbcRules.ninety, ``QsbcRules.overHalf, ``QsbcRules.fifo_nil,
            ``QsbcRules.fifo_total, ``QsbcRules.cash_issue_unrelated, ``QsbcRules.rollover_issue,
            ``QsbcRules.fresh_cash, ``QsbcRules.policy_before, ``QsbcRules.connected_nil,
            ``QsbcRules.explain],
          uses := ["R160", "R288"] },
        { id := "R290", kind := .law, title := "Successor resource rules: foreign and pre-1972 pools, conditions, original and predecessor owners", citation := "ITA 66.7(1)-(2.3), (6)-(9), (10.1), (11)-(18)"
          statement := "A successor deducts an original owner's pre-1972 pool, foreign exploration and development expenses, and " ++
            "30% of its cumulative foreign resource expense for a country, each against income from the acquired " ++
            "property (plus, for foreign pools, Canadian production income designated up to 10% of the pool), nil in " ++
            "the year of a non-arm's length acquisition for the country pool, sourced to countries reasonably. The " ++
            "rules apply only where all or substantially all the resource properties were acquired or an election was " ++
            "filed, never on a vertical amalgamation or winding-up. A development expense that would become " ++
            "exploration expense moves between the owner's pools; on an amalgamation, a partnership share of resource " ++
            "properties passes, its income limited to the wind-up share; acquisitions to avoid the limits are " ++
            "ignored. An original owner disposing of all its properties loses its pools, the year's claim deemed " ++
            "taken from them up to the specified amount; predecessors are deemed never to have acquired the " ++
            "properties (except for the year's deduction where allowed); an acquisition outside the rules breaks the " ++
            "chain; pre-June 6, 1987 dispositions bar later deductions. Proven: each deduction within its pool, the " ++
            "pre-1972 deduction within income, nil on a non-arm's length acquisition, the designation within 10%, " ++
            "vertical amalgamations excluded, reclassification preserving the total, amalgamated income within the " ++
            "actual share, the deemed claims within the specified amount, no predecessor exception for foreign " ++
            "exploration and development expenses, and a break resetting the chain."
          lean := [``SuccessorRules.Cede, ``SuccessorRules.Cede.paraB, ``SuccessorRules.Cede.deduction,
            ``SuccessorRules.Foreign, ``SuccessorRules.Foreign.fedeA, ``SuccessorRules.Foreign.freA,
            ``SuccessorRules.Foreign.designatedPart, ``SuccessorRules.Foreign.fedeB,
            ``SuccessorRules.Foreign.freB, ``SuccessorRules.Foreign.fede, ``SuccessorRules.Foreign.fre,
            ``SuccessorRules.sourced, ``SuccessorRules.Acquisition, ``SuccessorRules.Acquisition.applies,
            ``SuccessorRules.reclassify, ``SuccessorRules.portion, ``SuccessorRules.amalgamatedIncome,
            ``SuccessorRules.deemedNotAcquired, ``SuccessorRules.ownerPool, ``SuccessorRules.specified,
            ``SuccessorRules.deemedClaimed, ``SuccessorRules.successorBase, ``SuccessorRules.Kind,
            ``SuccessorRules.predecessorKeeps, ``SuccessorRules.recognized, ``SuccessorRules.barred,
            ``SuccessorRules.cede_le_remaining, ``SuccessorRules.cede_le_income,
            ``SuccessorRules.fede_le_pool, ``SuccessorRules.fre_le_pool, ``SuccessorRules.fre_non_arms_length,
            ``SuccessorRules.designated_le, ``SuccessorRules.vertical_excluded,
            ``SuccessorRules.reclassify_total, ``SuccessorRules.amalgamated_le,
            ``SuccessorRules.deemedClaimed_le, ``SuccessorRules.fede_predecessor,
            ``SuccessorRules.recognized_le, ``SuccessorRules.break_resets, ``SuccessorRules.explain],
          uses := ["R208", "R289"] },
        { id := "R291", kind := .law, title := "Foreign affiliate shares through partnerships: elections, stop-loss variants, exchanges, late elections", citation := "ITA 93(1.1)-(1.3), (2.02)-(7); 93.1"
          statement := "Elections under 93(1) are deemed made at the prescribed amount on an affiliate's gain or a 90(3) deemed " ++
            "gain; a member of a partnership disposing of affiliate shares may designate up to its share of the " ++
            "partnership's taxable gain, twice which is a dividend, its own taxable gain reduced by it. The stop-loss " ++
            "applies to allowable capital losses on a partnership's disposition of the shares, to losses on interests " ++
            "in partnerships holding them, and to a partnership's disposition of such interests, with dividends and " ++
            "hedge gains halved for allowable capital losses and earlier reductions converted between the measures; " ++
            "hedges that were themselves hedged do not count. Share-for-share exchanges among affiliates deny the " ++
            "loss and bump the new shares' cost by class value per share. Late elections carry a penalty of the " ++
            "lesser of 1/4% a month and $100 a month up to $8,000. Partnership members own and receive by the value " ++
            "of their interests, through tiers; a partnership of affiliates is a non-resident corporation; a related " ++
            "partnership shares a member's affiliates. Proven: the designation within the cap, the gain only reduced, " ++
            "the loss within itself when the currency part is, no hedge relief without a currency part, a conversion " ++
            "round trip never growing, specified gains excluded, the $8,000 cap, and value shares within the whole."
          lean := [``PartnershipAffiliates.deemedElection, ``PartnershipAffiliates.PartnershipSale,
            ``PartnershipAffiliates.PartnershipSale.disposed, ``PartnershipAffiliates.PartnershipSale.cap,
            ``PartnershipAffiliates.PartnershipSale.amount, ``PartnershipAffiliates.PartnershipSale.dividend,
            ``PartnershipAffiliates.PartnershipSale.gainAfter, ``PartnershipAffiliates.Route,
            ``PartnershipAffiliates.Route.halved, ``PartnershipAffiliates.Prior,
            ``PartnershipAffiliates.convert, ``PartnershipAffiliates.Hedge,
            ``PartnershipAffiliates.Hedge.counts, ``PartnershipAffiliates.hedgeTotal,
            ``PartnershipAffiliates.Loss, ``PartnershipAffiliates.Loss.b, ``PartnershipAffiliates.Loss.c,
            ``PartnershipAffiliates.Loss.formula, ``PartnershipAffiliates.Loss.hedgeAmount,
            ``PartnershipAffiliates.Loss.reduced, ``PartnershipAffiliates.Loss.reduction,
            ``PartnershipAffiliates.exemptBetweenAffiliates, ``PartnershipAffiliates.exchangeApplies,
            ``PartnershipAffiliates.bump, ``PartnershipAffiliates.lateValid, ``PartnershipAffiliates.penalty,
            ``PartnershipAffiliates.penaltyOwing, ``PartnershipAffiliates.byValue,
            ``PartnershipAffiliates.perShare, ``PartnershipAffiliates.indirect,
            ``PartnershipAffiliates.deemedCorporation, ``PartnershipAffiliates.deemedResident,
            ``PartnershipAffiliates.assumedShares, ``PartnershipAffiliates.sharesAffiliates,
            ``PartnershipAffiliates.amount_le_cap, ``PartnershipAffiliates.gainAfter_le,
            ``PartnershipAffiliates.reduced_no_currency, ``PartnershipAffiliates.reduced_le,
            ``PartnershipAffiliates.convert_round, ``PartnershipAffiliates.specified_excluded,
            ``PartnershipAffiliates.penalty_cap, ``PartnershipAffiliates.byValue_le,
            ``PartnershipAffiliates.indirect_nil, ``PartnershipAffiliates.explain],
          uses := ["R181", "R290"] },
        { id := "R292", kind := .law, title := "Foreign affiliate status: equity percentages, controlled foreign affiliates, qualifying interests, tracking interests", citation := "ITA 95(1) \"controlled foreign affiliate\", \"foreign affiliate\"; 95(2)(m), (2.01)-(2.21), (4)-(7), (9)-(13)"
          statement := "Equity percentages run through chains of corporations (the largest class proportion at each tier, " ++
            "multiplied down). A foreign affiliate is a non-resident corporation with a 1% equity percentage and 10% " ++
            "with related persons (not counting paths through them). A controlled foreign affiliate is controlled by " ++
            "the taxpayer, or would be with the shares of non-arm's length persons, any set of up to four other " ++
            "Canadian-resident shareholders and persons not at arm's length with them, looking through corporations, " ++
            "partnerships and fixed trusts by value and discretionary trusts in full. A qualifying interest is 10% of " ++
            "votes and value. Status gained or lost in a year by a share trade holds all year if held at either end. " ++
            "Foreign income bonds are shares unless deductible abroad; rights and trades to relate corporations or " ++
            "avoid tax are ignored or treated as exercised; stock dividends are nil; eligible controlled foreign " ++
            "affiliates may elect relevant cost base up to value; tracking interests make separate businesses, " ++
            "separate corporations or controlled foreign affiliates where avoiding FAPI is a purpose. Proven: direct " ++
            "within equity percentage, a foreign affiliate at least 1%, none of a non-resident-owned investment " ++
            "corporation, control by the taxpayer alone sufficing, look-through within the shares held, the relevant " ++
            "cost base at least the surplus-neutral value, and the tracking rules exclusive."
          lean := [``AffiliateStatus.ppm, ``AffiliateStatus.directEquity, ``AffiliateStatus.World,
            ``AffiliateStatus.World.equityVia, ``AffiliateStatus.World.equity,
            ``AffiliateStatus.foreignAffiliate, ``AffiliateStatus.qualifyingInterest,
            ``AffiliateStatus.throughPartnership, ``AffiliateStatus.Holder, ``AffiliateStatus.lookThrough,
            ``AffiliateStatus.Shareholder, ``AffiliateStatus.subsets, ``AffiliateStatus.votesOf,
            ``AffiliateStatus.countedVotes, ``AffiliateStatus.candidates, ``AffiliateStatus.controlled,
            ``AffiliateStatus.deemedThroughout, ``AffiliateStatus.countedIncome,
            ``AffiliateStatus.incomeBondIsShare, ``AffiliateStatus.relatedFor95_2a,
            ``AffiliateStatus.deemedOwned, ``AffiliateStatus.afterTrade, ``AffiliateStatus.stockDividend,
            ``AffiliateStatus.eligibleCfa, ``AffiliateStatus.relevantCostBase,
            ``AffiliateStatus.separateBusiness, ``AffiliateStatus.separateCorporation,
            ``AffiliateStatus.trackingCfa, ``AffiliateStatus.equity_zero, ``AffiliateStatus.direct_le_equity,
            ``AffiliateStatus.affiliate_one_percent, ``AffiliateStatus.nroic_none,
            ``AffiliateStatus.controlled_by_taxpayer, ``AffiliateStatus.lookThrough_le,
            ``AffiliateStatus.relevantCostBase_ge, ``AffiliateStatus.not_eligible_rcb,
            ``AffiliateStatus.tracking_exclusive, ``AffiliateStatus.stock_dividend_nil,
            ``AffiliateStatus.explain],
          uses := ["R173", "R230", "R291"] },
        { id := "R293", kind := .law, title := "FAPI financial institution rules, base erosion details and the eligible bank affiliate election", citation := "ITA 95(2.1), (2.11), (2.3)-(2.5), (3)-(3.2)"
          statement := "Regulated Canadian financial institutions and their affiliates deal at arm's length for currency " ++
            "derivatives in regulated arm's length foreign businesses; the regulated foreign financial institution " ++
            "exception to investment business is open only to regulated Canadian groups with $2 billion of equity or " ++
            "mostly regulated Canadian capital. Currency sales, a bank affiliate's securities trading for customers " ++
            "(other than Canadian shares, debt or Canada-only listings held over 10 days) and the related services, " ++
            "debt trading by a regulated affiliate with market presence and competitors, and a life insurer's " ++
            "affiliate's Canadian debt funding a mostly non-resident foreign life business are outside the base " ++
            "erosion rules; certain income is excluded income. An eligible Canadian bank may elect to move an " ++
            "eligible bank affiliate's net income from upstream deposits and Canadian government debt, beyond the " ++
            "part funded by excess liquidity, from FAPI to active business income, with arm's length treatment at 90% " ++
            "excess liquidity and the debts' value split for excluded property. Services exclude transport, goods " ++
            "trading, foreign transmission and toll manufacturing; designated property and contract manufacturing are " ++
            "defined. Proven: the exception needs a qualifying group, specified property is never excepted, debt " ++
            "trading relief within the debt income, D within E, the election within FAPI and the income, nil without " ++
            "excess liquidity, and the debts' value split exactly."
          lean := [``FapiInstitutions.Regulation, ``FapiInstitutions.Regulation.ok,
            ``FapiInstitutions.canadianInstitution, ``FapiInstitutions.currencyArmsLength,
            ``FapiInstitutions.Group, ``FapiInstitutions.Group.mayEstablish,
            ``FapiInstitutions.currencySaleExcepted, ``FapiInstitutions.Security,
            ``FapiInstitutions.specified, ``FapiInstitutions.Trade, ``FapiInstitutions.Trade.excepted,
            ``FapiInstitutions.Trade.servicesExcepted, ``FapiInstitutions.DebtTrading,
            ``FapiInstitutions.DebtTrading.excepted, ``FapiInstitutions.lifeExcepted,
            ``FapiInstitutions.canadianPart, ``FapiInstitutions.Source, ``FapiInstitutions.excluded,
            ``FapiInstitutions.average, ``FapiInstitutions.excessLiquidity, ``FapiInstitutions.aboveBenchmark,
            ``FapiInstitutions.Election, ``FapiInstitutions.Election.e, ``FapiInstitutions.Election.d,
            ``FapiInstitutions.Election.formula, ``FapiInstitutions.Election.deduction,
            ``FapiInstitutions.Election.active, ``FapiInstitutions.Election.armsLength,
            ``FapiInstitutions.excludedValue, ``FapiInstitutions.otherValue, ``FapiInstitutions.Service,
            ``FapiInstitutions.Service.counts, ``FapiInstitutions.relevantPerson, ``FapiInstitutions.Origin,
            ``FapiInstitutions.designated, ``FapiInstitutions.deemedManufactured,
            ``FapiInstitutions.establish_needs_member, ``FapiInstitutions.specified_short,
            ``FapiInstitutions.specified_not_excepted, ``FapiInstitutions.debt_excepted_le,
            ``FapiInstitutions.d_le_e, ``FapiInstitutions.deduction_le_fapi,
            ``FapiInstitutions.deduction_le_income, ``FapiInstitutions.no_liquidity,
            ``FapiInstitutions.value_split, ``FapiInstitutions.transport_not_service,
            ``FapiInstitutions.explain],
          uses := ["R183", "R226", "R292"] },
        { id := "R294", kind := .law, title := "Deemed acquisitions, fixed-place franchises, misclassified property and the class 14.1 transition", citation := "ITA 13(3), (4.2), (4.3), (6), (7.3), (7.41)-(7.6), (8), (9), (25), (33), (40)-(43)"
          statement := "An individual's off-calendar business computes recapture and terminal loss by fiscal period, unless the " ++
            "property was disposed of after the business ceased. A fixed-place franchise, concession or licence " ++
            "transferred under a written agreement with a joint election keeps its remaining life and draws the " ++
            "goodwill amounts out of class 14.1. Misclassified property can be put back in its class; " ++
            "estate-controlled corporations of unrelated testators are not related. Government payments for " ++
            "prescribed property (and capital costs otherwise outside the classes) are deemed capital costs, " ++
            "intangibles taking A x B / C; class 59 and 60 expenditures are deemed property; transferred-property " ++
            "cost is capped at its value. Assistance repaid after 2016 joins class 14.1 from the year of repayment; " ++
            "class 14.1 property reacquired in a series after a (39) disposition carries deemed allowances of the " ++
            "lesser of the (39) cost and a quarter of its own; former eligible capital property's cost for gains is " ++
            "grossed up 4/3; and pre-2016 earn-out amounts can be elected business income, still counting for the " ++
            "capital dividend account. Proven: the franchise amount split exactly, the transferee's own life without " ++
            "an election, the intangible share within the payment, the transfer cost within value, repaid assistance " ++
            "not grossed above itself, deemed allowances within a quarter, the earn-out split exactly, and estates of " ++
            "unrelated testators unrelated."
          lean := [``CcaAcquisitions.byFiscalPeriod, ``CcaAcquisitions.Franchise,
            ``CcaAcquisitions.Franchise.applies, ``CcaAcquisitions.Franchise.remainingLife,
            ``CcaAcquisitions.Franchise.toFormerProperty, ``CcaAcquisitions.Franchise.toClass14_1,
            ``CcaAcquisitions.classBefore, ``CcaAcquisitions.relatedThroughEstate,
            ``CcaAcquisitions.paymentCost, ``CcaAcquisitions.acquisitionDay,
            ``CcaAcquisitions.intangibleShare, ``CcaAcquisitions.owned, ``CcaAcquisitions.deemedProperty,
            ``CcaAcquisitions.transferCost, ``CcaAcquisitions.existedThroughout,
            ``CcaAcquisitions.repaidToClass, ``CcaAcquisitions.deductibleIn, ``CcaAcquisitions.deemedAllowed,
            ``CcaAcquisitions.costForGains, ``CcaAcquisitions.Contingent,
            ``CcaAcquisitions.Contingent.businessIncome, ``CcaAcquisitions.Contingent.capitalGain,
            ``CcaAcquisitions.Contingent.forCda, ``CcaAcquisitions.franchise_split,
            ``CcaAcquisitions.no_election_life, ``CcaAcquisitions.intangible_le,
            ``CcaAcquisitions.transferCost_le, ``CcaAcquisitions.repaid_le,
            ``CcaAcquisitions.deemed_le_quarter, ``CcaAcquisitions.contingent_split,
            ``CcaAcquisitions.estate_unrelated, ``CcaAcquisitions.explain],
          uses := ["R109", "R122", "R196", "R293"] },
        { id := "R295", kind := .law, title := "Investment tax credits through trusts and partnerships, and the limited partner cap", citation := "ITA 127(7), (8)-(8.5), (12)-(12.3)"
          statement := "Graduated rate estates designate credits to beneficiaries, deducting them; partnerships compute credits " ++
            "as if persons and members add their shares, specified members without the (a.1) and (e.1)(ii)-(iv) " ++
            "credits. A limited partner's share is capped at the credit on its expenditure base (at-risk amount at " ++
            "entry, contributions and net income, less distributions and earlier spending, limited to its proportion " ++
            "of the spending) and at its at-risk amount less clean economy credits; what is left goes to full-period " ++
            "non-specified members by investment; members may renounce part. Allocated credits are assistance " ++
            "reducing capital cost, current SR&ED pools and exploration pools, and deductions for later property are " ++
            "made in the later year. Proven: valid designations account for all the credits, a member's share within " ++
            "the credits and a specified member's within an ordinary one's, reallocation within what is left, the " ++
            "expenditure base within (a), the limited partner's credit within its at-risk amount and its (8) amount, " ++
            "and the deduction year never before the property's."
          lean := [``PartnershipCredits.designationsValid, ``PartnershipCredits.trustAfter,
            ``PartnershipCredits.Credits, ``PartnershipCredits.Credits.total,
            ``PartnershipCredits.memberShare, ``PartnershipCredits.unallocated,
            ``PartnershipCredits.reallocated, ``PartnershipCredits.afterElection,
            ``PartnershipCredits.LimitedPartner, ``PartnershipCredits.LimitedPartner.paraA,
            ``PartnershipCredits.LimitedPartner.base, ``PartnershipCredits.LimitedPartner.credit,
            ``PartnershipCredits.reduced, ``PartnershipCredits.deductionYear,
            ``PartnershipCredits.designations_total, ``PartnershipCredits.share_le_total,
            ``PartnershipCredits.specified_le, ``PartnershipCredits.reallocated_le,
            ``PartnershipCredits.base_le, ``PartnershipCredits.lp_credit_le_at_risk,
            ``PartnershipCredits.lp_credit_le, ``PartnershipCredits.deduction_not_before,
            ``PartnershipCredits.explain],
          uses := ["R101", "R205", "R237", "R286", "R294"] },
        { id := "R296", kind := .law, title := "SR&ED expenditure limits across groups, transfers of qualified expenditures, and anti-avoidance", citation := "ITA 127(10.4), (10.5), (10.61)-(10.64), (13)-(17), (21), (22), (24), (25)"
          statement := "Associated CCPCs and consolidated groups of eligible Canadian public corporations share one expenditure " ++
            "limit by agreement, or by the Minister's allocation if they do not agree within 30 days of notice; a " ++
            "public corporation in a group has none otherwise. A second year ending in a calendar year keeps the " ++
            "first's limit; short years prorate it, short fiscal years' revenue is annualized, and fewer than three " ++
            "years are averaged over those there are. Non-arm's length taxpayers may transfer the least of the " ++
            "specified amount, the transferor's pool and the would-be contract payments for the non-arm's length " ++
            "work, nil if all agreements overcommit the pool, not filed if late, informal or amended, and not " ++
            "received if the relationship was arranged for it; identified amounts keep their nature. Assistance for " ++
            "work a non-arm's length person did is that person's assistance; routed payments are not qualified " ++
            "expenditures, and receipts arranged away from being contract payments are. Proven: prorated limits " ++
            "within the limit, transfers within the pool and the contract payments, overcommitted, unfiled or " ++
            "arranged agreements transferring or receiving nothing, receipts within transfers, and deemed assistance " ++
            "within the performer's expenditures."
          lean := [``ResearchTransfers.memberLimit, ``ResearchTransfers.ministerValid,
            ``ResearchTransfers.shortYearDays, ``ResearchTransfers.prorated,
            ``ResearchTransfers.sameCalendarYear, ``ResearchTransfers.annualized,
            ``ResearchTransfers.averageRevenue, ``ResearchTransfers.Agreement,
            ``ResearchTransfers.Agreement.filed, ``ResearchTransfers.Agreement.transferred,
            ``ResearchTransfers.Agreement.received, ``ResearchTransfers.identificationsValid,
            ``ResearchTransfers.transferorCurrent, ``ResearchTransfers.deemedAssistance,
            ``ResearchTransfers.qualifiedExpenditure, ``ResearchTransfers.contractPayment,
            ``ResearchTransfers.minister_fallback, ``ResearchTransfers.prorated_le,
            ``ResearchTransfers.transferred_le_pool, ``ResearchTransfers.transferred_le_payments,
            ``ResearchTransfers.overcommitted, ``ResearchTransfers.unfiled_nothing,
            ``ResearchTransfers.arranged_nothing, ``ResearchTransfers.received_le,
            ``ResearchTransfers.assistance_le, ``ResearchTransfers.explain],
          uses := ["R166", "R240", "R245", "R295"] },
        { id := "R297", kind := .law, title := "Hybrid mismatch extensions and deductible foreign affiliate dividends", citation := "ITA 18.4(8), (9), (14)-(21); 113(2)-(7)"
          statement := "Ordinary income counts once per payment. A notional interest deduction abroad is a deemed payment whose " ++
            "mismatch is deemed hybrid. A substitute payment arrangement (a lent or transferred instrument, a related " ++
            "or structured payment reflecting its return, a hybrid underlying return, a non-resident party) has a " ++
            "mismatch of the lesser of the mismatch and the reflecting part. Specified entities count " ++
            "deemed-exercised rights, except to safeguard a loan; partnership tiers look through; several recipients " ++
            "get several payments; avoidance of the primary, secondary or dividend rule is recharacterized away. A " ++
            "foreign affiliate dividend deductible abroad is not a dividend for section 113, but the corporation " ++
            "deducts the lesser of it and the non-business-income tax on it times the relevant tax factor; 1975 " ++
            "holdings keep an adjusted cost base deduction and 1972-1975 dividends are exempt surplus. Proven: " ++
            "deduplicated inclusions within their total, notional mismatches within the deduction, the substitute " ++
            "payment mismatch within the reflecting part, safeguarding lenders not specified, the dividend split " ++
            "exactly, the foreign tax deduction within the non-dividend amount, and the 1975 deduction within the " ++
            "1975 cost."
          lean := [``HybridExtensions.counted, ``HybridExtensions.notionalMismatch,
            ``HybridExtensions.Substitute, ``HybridExtensions.Substitute.applies,
            ``HybridExtensions.Substitute.amount, ``HybridExtensions.specifiedEntity,
            ``HybridExtensions.throughTiers, ``HybridExtensions.separatePayments,
            ``HybridExtensions.antiAvoidance, ``HybridExtensions.formRequired, ``HybridExtensions.nonDividend,
            ``HybridExtensions.dividendPart, ``HybridExtensions.foreignTaxDeduction,
            ``HybridExtensions.deduction1975, ``HybridExtensions.exemptFrom1972,
            ``HybridExtensions.counted_nil, ``HybridExtensions.counted_le, ``HybridExtensions.notional_le,
            ``HybridExtensions.substitute_le, ``HybridExtensions.safeguard_not_specified,
            ``HybridExtensions.dividend_split, ``HybridExtensions.foreign_tax_le,
            ``HybridExtensions.deduction1975_le, ``HybridExtensions.explain],
          uses := ["R186", "R221", "R291", "R296"] },
        { id := "R298", kind := .law, title := "EIFEL details: denied capitalized interest, capacity transfers, exclusions, groups and inter-affiliate interest", citation := "ITA 18.2(3), (5)-(8), (10)-(19)"
          statement := "Capitalized interest denied under the EIFEL rule is deemed deducted for the capital cost and resource " ++
            "pools. Capacity-transfer elections may be extended or amended where reasonable and equitable, are " ++
            "reported in an information return (or a designated group filer's), confer no benefit, and consideration " ++
            "for them is a disposition at value with no income to the transferor. Interest from non-controlled " ++
            "affiliates' FAPI deductions, from related excluded entities, individuals and (for others) financial " ++
            "entities, or arranged to be included, is not interest and financing revenue; interposed parties are " ++
            "tax-indifferent investors; eligible group entities of a common third are each other's; government and " ++
            "charity links do not count. Interest between controlled foreign affiliates is counted as the payer's " ++
            "expense only to the ownership-difference part plus its net-revenue part, and as the recipient's revenue " ++
            "in proportion. Proven: pools never increase, no transferor income, interest from related individuals " ++
            "always excluded, both inter-affiliate inclusions within the interest, no ownership-difference part with " ++
            "equal ownership, and government-only links not counting."
          lean := [``EifelRules.poolAfter, ``EifelRules.extensionAllowed, ``EifelRules.returnFiled,
            ``EifelRules.transfereeGain, ``EifelRules.transferorCost, ``EifelRules.transferorIncome,
            ``EifelRules.throughTiers, ``EifelRules.Counterparty, ``EifelRules.excludedFromRevenue,
            ``EifelRules.taxIndifferent, ``EifelRules.eligibleGroup, ``EifelRules.countsForGroup,
            ``EifelRules.InterAffiliate, ``EifelRules.InterAffiliate.a, ``EifelRules.InterAffiliate.b,
            ``EifelRules.InterAffiliate.payerExpense, ``EifelRules.InterAffiliate.recipientRevenue,
            ``EifelRules.poolAfter_le, ``EifelRules.transferor_no_income, ``EifelRules.individual_excluded,
            ``EifelRules.payer_le, ``EifelRules.recipient_le, ``EifelRules.same_ownership,
            ``EifelRules.government_only, ``EifelRules.explain],
          uses := ["R144", "R165", "R292", "R297"] },
        { id := "R299", kind := .law, title := "Partnerships: leaving members, income rights, inclusion rates, at-risk anti-avoidance, elections, becoming Canadian", citation := "ITA 96(1.01), (1.2)-(1.8), (2), (2.01), (2.11), (2.6), (2.7), (3), (5)-(9)"
          statement := "A leaving member shares the period's income but its at-risk and cost computations end just before it " ++
            "left. A retired partner selling its income right includes the proceeds, deducting the right's undeducted " ++
            "cost; the right is not capital property. Partnership capital gains are rescaled from the partnership's " ++
            "inclusion fraction to the member's. Specified members' shares on transferred interests are attributed. " ++
            "For the at-risk amount, debts repaid and contributions returned in a series of loans do not count. " ++
            "Partnership elections bind only if made for all members with authority. Late 97(2) and 98(3) elections " ++
            "cost the lesser of 1/4% a month of the excess and $100 a month up to $8,000. A foreign partnership " ++
            "gaining a Canadian member resets foreign property to the lesser of cost and value and forgets earlier " ++
            "losses on it. Proven: the leaving member's period never later, the right deduction within the inclusion, " ++
            "the same fraction leaving gains unchanged, contributions never increased, the $8,000 cap, reset cost " ++
            "within cost, and avoidance residents ignored."
          lean := [``PartnershipRules.periodEndFor, ``PartnershipRules.rightDeduction,
            ``PartnershipRules.rightIncome, ``PartnershipRules.rescale, ``PartnershipRules.Era,
            ``PartnershipRules.Era.fraction, ``PartnershipRules.attributed, ``PartnershipRules.costAddBack,
            ``PartnershipRules.effectiveContribution, ``PartnershipRules.stillOwing,
            ``PartnershipRules.electionValid, ``PartnershipRules.lateValid, ``PartnershipRules.penalty,
            ``PartnershipRules.excess97, ``PartnershipRules.excess98, ``PartnershipRules.resetCost,
            ``PartnershipRules.earlierLoss, ``PartnershipRules.becomesCanadian,
            ``PartnershipRules.period_not_later, ``PartnershipRules.rightDeduction_le,
            ``PartnershipRules.rescale_same, ``PartnershipRules.contribution_le,
            ``PartnershipRules.penalty_cap, ``PartnershipRules.reset_le, ``PartnershipRules.avoidance_ignored,
            ``PartnershipRules.explain],
          uses := ["R101", "R298"] },
        { id := "R300", kind := .law, title := "SR&ED: related businesses, availability for use, foreign salary, foreign SR&ED, filing, non-arm's length work", citation := "ITA 37(1.1)-(7), (10)-(13)"
          statement := "SR&ED for a related, actively engaged corporation's business is related to the taxpayer's; capital " ++
            "expenditures are made when the property is available for use; SR&ED in Canada's exclusive economic zone " ++
            "in a Canadian business is in Canada; Canadian-resident employees' salary for supporting SR&ED abroad " ++
            "counts as Canadian up to 10% of the Canadian SR&ED salary. Other current foreign SR&ED, and payments to " ++
            "approved institutions with rights to the results, are deductible against business income. Rights bought " ++
            "are not deductible, gifts deductible here get no charitable relief, capital claims are capital cost " ++
            "allowance on a separate class, and expenditures need a prescribed form with claim-preparer information " ++
            "within 12 months after the filing-due date or they are not SR&ED. Work for a non-arm's length person " ++
            "that would be SR&ED for it is SR&ED. Proven: the foreign salary within 10% of the Canadian salary, " ++
            "capital expenditures never made before availability, late forms claiming nothing, purchased rights not " ++
            "deductible, and the economic zone needing a Canadian business."
          lean := [``ResearchRules.relatedToBusiness, ``ResearchRules.madeOn, ``ResearchRules.Place,
            ``ResearchRules.inCanada, ``ResearchRules.ForeignSalary, ``ResearchRules.ForeignSalary.qualifies,
            ``ResearchRules.deemedCanadian, ``ResearchRules.foreignDeduction, ``ResearchRules.deductible,
            ``ResearchRules.giftClaim, ``ResearchRules.formTimely, ``ResearchRules.claimable,
            ``ResearchRules.isResearch, ``ResearchRules.deemed_le_tenth, ``ResearchRules.not_before_available,
            ``ResearchRules.late_form_nil, ``ResearchRules.rights_nil, ``ResearchRules.zone_needs_business,
            ``ResearchRules.explain],
          uses := ["R166", "R233", "R296"] },
        { id := "R301", kind := .law, title := "Dividend refunds: set-off, interest, the 1981 relief and the opening eligible and non-eligible accounts", citation := "ITA 129(2)-(2.2), (3.1), (5), (5.1), (7), (8)"
          statement := "The Minister may apply a dividend refund to another liability instead of paying it; interest runs from " ++
            "the later of 120 days after the year end and, for a late return, 30 days after filing, to payment, and " ++
            "interest paid on a refund later reduced becomes payable back. A private non-CCPC with pre-November 13, " ++
            "1981 dispositions computes its refundable amount as a CCPC, capped at the disposition alone. In the " ++
            "first year of the eligible and non-eligible refundable dividend tax accounts, a CCPC throughout both " ++
            "years with no 89(11) election opens its eligible account at the lesser of RDTOH less the dividend refund " ++
            "and (GRIP less net eligible dividends) × 38⅓%, the rest non-eligible; any other corporation opens it at " ++
            "RDTOH less the refund; (5.1) extends this to amalgamations; capital gains dividends are not taxable " ++
            "dividends here. Proven: the amount applied and paid out add up to the refund; interest never starts " ++
            "before 120 days, and at 120 days for an on-time return; the two opening balances add up to RDTOH less " ++
            "the refund; the eligible balance never exceeds it; the 1981 relief is capped; and capital gains " ++
            "dividends add nothing."
          lean := [``RefundTiming.applied, ``RefundTiming.paidOut, ``RefundTiming.interestStart,
            ``RefundTiming.interestDays, ``RefundTiming.interestOverpaid, ``RefundTiming.Transitional,
            ``RefundTiming.Transitional.applies, ``RefundTiming.refundable, ``RefundTiming.Prior,
            ``RefundTiming.Prior.clauseA, ``RefundTiming.Prior.clauseB, ``RefundTiming.Prior.paraA,
            ``RefundTiming.openingEligible, ``RefundTiming.openingNonEligible,
            ``RefundTiming.amalgamationApplies, ``RefundTiming.Dividend, ``RefundTiming.counted,
            ``RefundTiming.applied_add_paid, ``RefundTiming.start_after_120, ``RefundTiming.on_time_120,
            ``RefundTiming.opening_split, ``RefundTiming.eligible_le, ``RefundTiming.relief_capped,
            ``RefundTiming.capital_gains_nil, ``RefundTiming.explain],
          uses := ["R45", "R47", "R155", "R300"] },
        { id := "R302", kind := .law, title := "Capital dividend account resets, simultaneous dividends, the 2006 opening pool, and 89(11) revocations", citation := "ITA 89(1.01)-(3), (7), (12), (13), (14.1)-(15)"
          statement := "A formerly non-resident-controlled private corporation becoming a CCPC (other than by a shareholder's " ++
            "move) and a corporation ceasing to be exempt each have their capital dividend account reset; 1982 life " ++
            "insurance grandfathering is lost on a prescribed premium or increase, and passes to an amalgamated or " ++
            "parent corporation; dividends payable at once on several classes are ordered by the corporation's timely " ++
            "designation or else the Minister's; a CCPC throughout its first 2006 year opens its general rate income " ++
            "pool at 63% of its 2001-2005 full rate taxable income plus attributable connected dividends, less " ++
            "taxable dividends paid, not below nil; an 89(11) election is revoked by a timely notice, after which " ++
            "later changes need the Minister's written consent; late 89(14) designations may be accepted within three " ++
            "years (six for the ERDTOH (a)(iii) case); and (15) reads the deposit insurance corporation test. Proven: " ++
            "the (1.1) and (1.2) resets, the opening pool never above A, invalidity of later changes without consent " ++
            "and of late revocations, and the three-year limit."
          lean := [``AccountResets.Reset, ``AccountResets.afterReset, ``AccountResets.grandfathered,
            ``AccountResets.beneficiarySince, ``AccountResets.payableOrder, ``AccountResets.Opening2006,
            ``AccountResets.Opening2006.a, ``AccountResets.Opening2006.pool, ``AccountResets.Change,
            ``AccountResets.validity, ``AccountResets.lateDesignationOk, ``AccountResets.depositInsurance,
            ``AccountResets.ccpc_reset, ``AccountResets.exempt_nil, ``AccountResets.pool_le_a,
            ``AccountResets.no_consent_invalid, ``AccountResets.late_revocation, ``AccountResets.three_years,
            ``AccountResets.explain],
          uses := ["R26", "R47", "R159", "R301"] },
        { id := "R303", kind := .law, title := "Transfer pricing: order of operations, the documentation exemption, gross revenue, and affiliate carve-outs", citation := "ITA 247(1.1), (1.2), (2.03), (2.04), (2.1), (4.1), (5)-(7.1), (9), (11), (14), (15)"
          statement := "Transactions are analyzed by their economically relevant characteristics, consistently with the Transfer " ++
            "Pricing Guidelines and their most appropriate method; the (2.02) adjustments are made before the other " ++
            "provisions (245 included) apply to the adjusted amounts. (4) does not apply where prescribed conditions " ++
            "and documentation are met. For the penalty threshold, a member's gross revenue includes its income-share " ++
            "of a partnership's gross revenue (a deemed $1,000,000 income when nil), through tiers, and ignores " ++
            "transactions meant to inflate it. Interest on, and guarantee fees for, 17(8)(a) or (b) amounts owed by a " ++
            "controlled foreign affiliate are not adjusted. The Minister may reduce (13)(b) interest; and sections " ++
            "15, 56(2), 212.3(2) and 246 do not reach amounts deemed a (12) dividend. Proven: a member's share never " ++
            "exceeds the partnership's revenue; inflating transactions add nothing; carved-out transactions are not " ++
            "adjusted; the Minister can only reduce interest; and tiers never raise a share."
          lean := [``TransferPricingRules.adjustedAmounts, ``TransferPricingRules.documentationRequired,
            ``TransferPricingRules.Interest, ``TransferPricingRules.Interest.grossRevenue,
            ``TransferPricingRules.throughTiers, ``TransferPricingRules.Revenue,
            ``TransferPricingRules.grossRevenue, ``TransferPricingRules.Carveout,
            ``TransferPricingRules.Carveout.applies, ``TransferPricingRules.withCarveouts,
            ``TransferPricingRules.interestAfter, ``TransferPricingRules.stillReached,
            ``TransferPricingRules.share_le, ``TransferPricingRules.inflate_nil,
            ``TransferPricingRules.carveout_nil, ``TransferPricingRules.interest_le,
            ``TransferPricingRules.tiers_le, ``TransferPricingRules.explain],
          uses := ["R101", "R171", "R175", "R302"] },
        { id := "R304", kind := .law, title := "Foreign spin-offs", citation := "ITA 86.1"
          statement := "An eligible distribution is not income and 52(2) does not apply. It must be on all the taxpayer's common " ++
            "shares and consist solely of common shares of another corporation the distributor owned; for a " ++
            "non-prescribed distribution both corporations are US-resident, never Canadian, the class widely held and " ++
            "US-listed or SEC-registered, and US shareholders untaxed under the Code; for a prescribed one, the same " ++
            "in another treaty country; the distributor informs the Minister within six months and the taxpayer " ++
            "elects with its return. The original share's cost is split by value immediately after, the spin-off " ++
            "share taking the part moved; a dealer's spin-off share is not an inventory acquisition; and the Minister " ++
            "may reassess at any time if foreign tax-free status fails. Proven: the reduction never exceeds the cost, " ++
            "cost is conserved, an eligible distribution adds no income, and a once-Canadian corporation or a missing " ++
            "election rules it out."
          lean := [``ForeignSpinOff.Distribution, ``ForeignSpinOff.Distribution.paraC,
            ``ForeignSpinOff.Distribution.paraD, ``ForeignSpinOff.Distribution.informed,
            ``ForeignSpinOff.Distribution.eligible, ``ForeignSpinOff.included, ``ForeignSpinOff.reduction,
            ``ForeignSpinOff.allocate, ``ForeignSpinOff.inventoryAcquisitions,
            ``ForeignSpinOff.openReassessment, ``ForeignSpinOff.reduction_le, ``ForeignSpinOff.cost_conserved,
            ``ForeignSpinOff.eligible_nil, ``ForeignSpinOff.once_canadian, ``ForeignSpinOff.no_election,
            ``ForeignSpinOff.explain],
          uses := ["R27", "R65", "R303"] },
        { id := "R305", kind := .law, title := "Interest accrual, investment contracts, strip bonds, NISA Fund No. 2 and flipped property", citation := "ITA 12(2)-(4.1), (9.1), (10.1), (10.3), (10.4), (11) \"anniversary day\", \"investment contract\", (12)-(14)"
          statement := "Corporations, partnerships and similar holders include interest on a debt obligation (other than income " ++
            "bonds and debentures, NISA and indexed debt obligations) as it accrues, or earlier when received or " ++
            "receivable, to the extent not included before; other holders include interest accrued on investment " ++
            "contracts to each anniversary day; neither applies to the part of a year an obligation is impaired with " ++
            "a 20(1)(l)(ii) deduction. The cost-recovery part of a strip bond's proceeds is not income; inducements " ++
            "paid to a member for a partnership's activities are the partnership's; NISA Fund No. 2 balances are " ++
            "deemed paid out before an acquisition of control; and a Canadian housing unit held under 365 days, " ++
            "absent a listed life event, is business inventory whose loss is nil. Proven: impaired obligations accrue " ++
            "nothing; received interest is always included by an annual accrual holder; income bonds never accrue; a " ++
            "year's holding is never a flip; and a flip's loss is nil."
          lean := [``AccrualRules.Holder, ``AccrualRules.Kind, ``AccrualRules.excludedFrom3,
            ``AccrualRules.investmentContract, ``AccrualRules.anniversaries, ``AccrualRules.Obligation,
            ``AccrualRules.Obligation.inclusion, ``AccrualRules.stripIncome,
            ``AccrualRules.inducementRecipient, ``AccrualRules.nisaPaidOut, ``AccrualRules.LifeEvent,
            ``AccrualRules.Flip, ``AccrualRules.Flip.excused, ``AccrualRules.Flip.flipped,
            ``AccrualRules.Flip.businessResult, ``AccrualRules.impaired_nil, ``AccrualRules.received_included,
            ``AccrualRules.income_bond, ``AccrualRules.year_not_flip, ``AccrualRules.flip_loss_nil,
            ``AccrualRules.explain],
          uses := ["R49", "R151", "R304"] },
        { id := "R306", kind := .law, title := "Lenders' reserves and bad debts", citation := "ITA 20(1)(l)(ii), (l.1), (p)(ii); 12(1)(d.1); 20(2.3), (2.4), (27), (30)"
          statement := "A financial institution or lender deducts a reserve for impaired loans (its specified debt obligations, " ++
            "or loans made in the ordinary course of lending), not mark-to-market, of the percentage claimed of its " ++
            "prescribed reserve amount plus its specified percentage of the lesser of the reasonable non-sectoral " ++
            "reserves for the other impaired loans and 0.9 × its GAAP impairment allowance less the cumulative " ++
            "specified reserve adjustments (0.1 × carrying amount × effective rate × days impaired / 365). Insurers " ++
            "and lenders also deduct a credit risk reserve on guarantees and similar instruments of the lesser of a " ++
            "reasonable amount and 90% of GAAP, included back next year, and write off the uncollectible part of " ++
            "qualifying loans. A loan bought at fair market value from a related lender that made it in the ordinary " ++
            "course is deemed in the ordinary course. Proven: (D) never exceeds 90% of the GAAP allowance; " ++
            "mark-to-market property never counts; the credit risk reserve never exceeds 90% of GAAP; and a " ++
            "non-lender has no reserve."
          lean := [``LendingReserves.Lender, ``LendingReserves.Lender.qualifies, ``LendingReserves.Loan,
            ``LendingReserves.Loan.inOrdinaryCourse, ``LendingReserves.eligible,
            ``LendingReserves.Loan.adjustment, ``LendingReserves.Year, ``LendingReserves.Year.specifiedPct,
            ``LendingReserves.Year.paraC, ``LendingReserves.Year.impaired, ``LendingReserves.Year.n,
            ``LendingReserves.Year.capII, ``LendingReserves.Year.paraD, ``LendingReserves.Year.reserve,
            ``LendingReserves.Year.uncollectible, ``LendingReserves.creditRisk, ``LendingReserves.reversal,
            ``LendingReserves.paraD_le, ``LendingReserves.mtm_out, ``LendingReserves.creditRisk_le,
            ``LendingReserves.nonlender_nil, ``LendingReserves.explain],
          uses := ["R77", "R241", "R305"] },
        { id := "R307", kind := .law, title := "Special bad debts, land mortgages, conventions, foreign taxes, terminal loss limits and assumed undertakings", citation := "ITA 20(1.1), (1.2), (4.1), (4.11), (5), (5.1), (9), (10), (12), (12.1), (13), (14.2), (16.1)-(16.3), (19), (20), (24), (25), (27.1), (28)"
          statement := "Bad debts for timber resource property proceeds are deductible, and for zero-emission vehicles to the " ++
            "lesser of the 13(7)(i)(ii) share of the amount owing and the capital cost less that share of what was " ++
            "realized. A seller of depreciable property who took a land mortgage and sells it at a loss deducts the " ++
            "shortfall, less any gain over capital cost (all of it for timber). 20(1)(cc) amounts may be spread over " ++
            "ten years; two conventions a year are deductible; foreign non-business-income tax and 126(4.1) foreign " ++
            "tax may be deducted within limits; the accrued interest on a transferred discounted obligation is " ++
            "computed; 20(16) terminal losses are barred for expensive cars, replaced 13(4.3) property and continuing " ++
            "Class 14.1, with fiscal-period timing for individuals; life insurance dispositions give a loss up to " ++
            "amounts included; a reasonable payment to assume an undertaking is deductible on a timely joint " ++
            "election, with no reserve; and rental income from a building not yet in use can be sheltered by CCA. " ++
            "Proven: the vehicle deduction never exceeds its capital cost; the mortgage deduction never exceeds the " ++
            "shortfall; the spread ends after ten years; expensive cars have no terminal loss; an elected assumption " ++
            "ends the reserve; and the building CCA never exceeds the rent."
          lean := [``DeductionRules.timberBadDebt, ``DeductionRules.zevProceeds, ``DeductionRules.zevBadDebt,
            ``DeductionRules.Mortgage, ``DeductionRules.Mortgage.shortfall,
            ``DeductionRules.Mortgage.deduction, ``DeductionRules.spread, ``DeductionRules.Convention,
            ``DeductionRules.conventions, ``DeductionRules.foreignTax12, ``DeductionRules.foreignTax12_1,
            ``DeductionRules.accruedOnTransfer, ``DeductionRules.TerminalFacts,
            ``DeductionRules.TerminalFacts.allowed, ``DeductionRules.fiscalPeriodBasis,
            ``DeductionRules.lifePolicyLoss, ``DeductionRules.Assumption, ``DeductionRules.Assumption.valid,
            ``DeductionRules.Assumption.deduction, ``DeductionRules.Assumption.reserveAllowed,
            ``DeductionRules.buildingCca, ``DeductionRules.zev_le, ``DeductionRules.mortgage_le,
            ``DeductionRules.spread_ends, ``DeductionRules.car_no_loss, ``DeductionRules.elected_no_reserve,
            ``DeductionRules.building_le, ``DeductionRules.explain],
          uses := ["R24", "R151", "R174", "R306"] },
        { id := "R308", kind := .law, title := "Flow-through shares: the 36-month window, development expenses as exploration, prohibited relationships, filings and penalties", citation := "ITA 66(12.6001)-(12.602), (12.63), (12.67)-(12.702), (12.731)-(12.75)"
          statement := "Agreements from March 2018 through 2020 have 36 months to incur renounceable expenses. A corporation " ++
            "with at most $15,000,000 of taxable capital (its own and its associated corporations', for their last " ++
            "years ended more than 30 days before, with the allowance and amalgamation adjustments) could renounce " ++
            "qualifying development expenses as exploration expenses, net of assistance, overhead and prior " ++
            "renunciations, within the consideration, its cumulative development expense, and $1,000,000 a year for " ++
            "the associated group. Renunciations do not stand for expenses from an unrelated corporation, for " ++
            "(12.601) amounts to a trust, corporation or partnership with a prohibited relationship, or for " ++
            "re-renounced (12.62) development expenses. The selling instrument, renunciation, partnership allocation " ++
            "and assistance forms each have deadlines, and a missed one denies the expense or the flow-through; late " ++
            "filings and renunciations within 90 days (or with the Minister's leave) are saved by a penalty of ¼% of " ++
            "the amount, between $100 and $15,000. Proven: the penalty is at least $100 and at most $15,000; (12.601) " ++
            "renunciations never exceed $1,000,000 and are nil above $15,000,000 of taxable capital; unrelated " ++
            "corporations' expenses never pass on; and filings within 90 days with the penalty are saved."
          lean := [``FlowThroughRules.windowMonths, ``FlowThroughRules.Capital,
            ``FlowThroughRules.Capital.amount, ``FlowThroughRules.taxableCapitalAmount,
            ``FlowThroughRules.CdeRenunciation, ``FlowThroughRules.CdeRenunciation.effective,
            ``FlowThroughRules.Investor, ``FlowThroughRules.Investor.prohibited, ``FlowThroughRules.Source,
            ``FlowThroughRules.standing, ``FlowThroughRules.Document, ``FlowThroughRules.Document.dueMonth,
            ``FlowThroughRules.penalty, ``FlowThroughRules.lateOk, ``FlowThroughRules.afterFiling,
            ``FlowThroughRules.lookbackTestYear, ``FlowThroughRules.penalty_ge, ``FlowThroughRules.penalty_le,
            ``FlowThroughRules.cde_le_million, ``FlowThroughRules.large_nil, ``FlowThroughRules.unrelated_out,
            ``FlowThroughRules.within_90, ``FlowThroughRules.explain],
          uses := ["R169", "R170", "R197", "R307"] },
        { id := "R309", kind := .law, title := "Resource pool adjustments: receivables, unitizations, foreign recoveries, short years, the offset designation and partnership timing", citation := "ITA 66(12.1)-(12.5), (13), (13.1), (14.2)-(14.6), (16)-(21)"
          statement := "Amounts receivable for property or services whose cost was primarily exploration or development expense " ++
            "reduce the matching pool; unitization payments reduce the recipient's pool and are the payer's expense; " ++
            "foreign recoveries reduce foreign exploration and development expenses, any excess (less amounts " ++
            "designated to a country's pools) being income; a partnership's receivables are its members'. An outlay " ++
            "is deducted under one provision only; rate-based limits are prorated in short years; a corporation may " ++
            "designate up to 30% of its prescribed development expense into its cumulative offset account; late or " ++
            "amended designations cost the lesser of ¼% per month and $100 per month, at most $8,000. A partnership " ++
            "is a person for flow-through purposes, is not at arm's length with a corporation whose look-back expense " ++
            "returns to it, and its members incur their shares at the fiscal period end; renunciations must also work " ++
            "on real timing; and lithium brine wells are mines. Proven: share consideration moves nothing; the " ++
            "designation never exceeds 30% of prescribed development expense; the penalty never exceeds $8,000; short " ++
            "years never raise a limit; and income clears the foreign pool."
          lean := [``ResourceAdjustments.Pool, ``ResourceAdjustments.Receivable,
            ``ResourceAdjustments.Receivable.toPool, ``ResourceAdjustments.payerExpense,
            ``ResourceAdjustments.ForeignRecovery, ``ResourceAdjustments.ForeignRecovery.income,
            ``ResourceAdjustments.ForeignRecovery.remaining, ``ResourceAdjustments.ForeignRecovery.toCountry,
            ``ResourceAdjustments.memberShare, ``ResourceAdjustments.shortYear, ``ResourceAdjustments.Offset,
            ``ResourceAdjustments.Offset.room, ``ResourceAdjustments.Offset.designate,
            ``ResourceAdjustments.designationPenalty, ``ResourceAdjustments.armsLength17,
            ``ResourceAdjustments.incurredOn, ``ResourceAdjustments.mayRenounce, ``ResourceAdjustments.mines,
            ``ResourceAdjustments.share_none, ``ResourceAdjustments.designate_le,
            ``ResourceAdjustments.penalty_le, ``ResourceAdjustments.short_le,
            ``ResourceAdjustments.income_clears, ``ResourceAdjustments.explain],
          uses := ["R169", "R170", "R308"] },
        { id := "R310", kind := .law, title := "Wells reclassified, partners' pool amounts, and shares issued for resource expenses: cost and paid-up capital", citation := "ITA 66.1(6.1)-(10), 66.2(5.1)-(8), 66.21(2), (5), 66.3, 66.4(5.1)-(7), 66.5"
          statement := "On a first discovery, 24 months without production, or abandonment of a dry well, the well's renounced, " ++
            "unitized and earlier own development expenses (not restricted, nor, for a discovery, recent ones) less " ++
            "assistance become exploration expense; a well certificate is void on early production or misinformation. " ++
            "A partner's share of the partnership's pool amounts is its own for its year containing the partnership's " ++
            "year end (or a 115(4) deemed year end). Shares acquired for resource expenses, and flow-through shares, " ++
            "cost nil; the issuer's paid-up capital is ground by the increase less the excess of the consideration " ++
            "over half the expenses, with an add-back for the extra deemed dividends the grind causes. The pre-1995 " ++
            "cumulative offset account deduction is limited after an acquisition of control. Proven: the grind never " ++
            "exceeds the increase; a share sold for at most half the expenses is fully ground; flow-through shares " ++
            "cost nil; restricted expenses never move; and the offset deduction never exceeds the claim."
          lean := [``ResourcePoolRules.WellEvent, ``ResourcePoolRules.WellExpense,
            ``ResourcePoolRules.WellExpense.late, ``ResourcePoolRules.reclassified,
            ``ResourcePoolRules.certificateStands, ``ResourcePoolRules.attributedYear,
            ``ResourcePoolRules.memberShare, ``ResourcePoolRules.pre1980Arrangement,
            ``ResourcePoolRules.ShareTreatment, ``ResourcePoolRules.acquired, ``ResourcePoolRules.grind,
            ``ResourcePoolRules.addBack, ``ResourcePoolRules.pucAfter, ``ResourcePoolRules.offsetDeduction,
            ``ResourcePoolRules.grind_le, ``ResourcePoolRules.full_grind, ``ResourcePoolRules.nil_cost,
            ``ResourcePoolRules.restricted_out, ``ResourcePoolRules.offset_le, ``ResourcePoolRules.explain],
          uses := ["R169", "R170", "R309"] },
        { id := "R311", kind := .law, title := "The logging tax credit, the 20-year carry-forward, expenditure limit association, and qualified property rules", citation := "ITA 127(1), (2), (9.01), (9.02), (10), (10.22), (10.23), (10.31), (11), (11.2)-(11.4), (36)"
          statement := "A taxpayer deducts, for each province, the lesser of 2/3 of the provincial logging tax and 6⅔% of its " ++
            "logging income there, in total at most 6⅔% of its adjusted taxable income. Investment tax credits carry " ++
            "forward 10 years, plus one for each year beyond 11 ended after 1997, up to 20. CCPCs associated only " ++
            "through 256(1.2)(a) with differing shareholders are unassociated for the expenditure limit if the " ++
            "Minister is satisfied; a standalone CCPC may elect the revenue-based limit. Qualified property excludes " ++
            "non-manufacturing activities and counts only once available for use; and an apprentice working for " ++
            "related employers counts only for the one they designate. Proven: the logging credit is capped; the " ++
            "carry-forward never exceeds 20 years and is 10 for taxpayers with at most 11 post-1997 years; the " ++
            "Minister's satisfaction is required; and undesignated apprentice wages are nil."
          lean := [``CreditRules.Logging, ``CreditRules.Logging.credit, ``CreditRules.loggingCredit,
            ``CreditRules.carryForward, ``CreditRules.Pair, ``CreditRules.Pair.unassociated,
            ``CreditRules.revenueElection, ``CreditRules.Activity, ``CreditRules.Activity.qualifies,
            ``CreditRules.acquiredFor127, ``CreditRules.apprenticeWages, ``CreditRules.logging_le,
            ``CreditRules.carry_le, ``CreditRules.carry_ten, ``CreditRules.minister_needed,
            ``CreditRules.undesignated_nil, ``CreditRules.explain],
          uses := ["R166", "R206", "R310"] },
        { id := "R312", kind := .law, title := "Carrying debt-forgiveness reductions of adjusted cost base over to a transferee", citation := "ITA 53(1.1), (1.2), (4)-(6)"
          statement := "A pre-1974 section 85 transfer for non-share consideration is a contribution of capital of the agreed " ++
            "amount less the consideration's value; flow-through entity interests all worth nil are worth $1 each. " ++
            "Where a specified property whose adjusted cost base was reduced under 53(2)(g.1) passes by a listed " ++
            "rollover, to a non-arm's length transferee, or on an amalgamation, the reductions (less the vendor's " ++
            "gain) are carried over to the transferee, deducted and added back so its base keeps the record. Proven: " ++
            "the carry-over never exceeds the vendor's reductions; arm's length sales carry nothing; a vendor gain at " ++
            "least the reductions absorbs them; and nil values become $1 each."
          lean := [``ForgivenBaseCarryover.contribution, ``ForgivenBaseCarryover.valueEach,
            ``ForgivenBaseCarryover.Route, ``ForgivenBaseCarryover.Transfer,
            ``ForgivenBaseCarryover.Transfer.carried, ``ForgivenBaseCarryover.Transfer.transfereeBase,
            ``ForgivenBaseCarryover.carried_le, ``ForgivenBaseCarryover.arms_length_nil,
            ``ForgivenBaseCarryover.gain_absorbs, ``ForgivenBaseCarryover.nil_to_dollar,
            ``ForgivenBaseCarryover.explain],
          uses := ["R137", "R311"] },
        { id := "R313", kind := .law, title := "The branch interest tax on authorized foreign banks", citation := "ITA 218.2"
          statement := "An authorized foreign bank pays 25% (or the treaty's rate for this Part, or else its rate on " ++
            "related-party interest) on 15% of the interest it deducted under 20.2 beyond interest on its liabilities " ++
            "to others, unless its treaty country imposes nothing similar on Canadian banks. Proven: a branch funded " ++
            "only by outside borrowing has no taxable interest expense; reciprocity exempts; and without a treaty the " ++
            "rate is 25%."
          lean := [``BranchInterestTax.Treaty, ``BranchInterestTax.Bank,
            ``BranchInterestTax.Bank.taxableInterestExpense, ``BranchInterestTax.Bank.rateBp,
            ``BranchInterestTax.Bank.tax, ``BranchInterestTax.external_nil,
            ``BranchInterestTax.reciprocal_nil, ``BranchInterestTax.no_treaty_25,
            ``BranchInterestTax.explain],
          uses := ["R49", "R82", "R312"] },
        { id := "R314", kind := .law, title := "Foreign affiliate dumping, the rest: investments, pertinent loans, cross-border classes, paid-up capital reinstatement and the exceptions' limits", citation := "ITA 212.3(4)-(6), (7.1)-(15), (18.1)-(26)"
          statement := "An investment is a share acquisition, capital contribution, non-ordinary-course loan or debt purchase " ++
            "(not a pertinent loan), an extension, an indirect acquisition through a Canadian corporation more than " ++
            "75% in foreign affiliate shares, or an option on any of these. A pertinent loan needs a timely joint " ++
            "election (late within three years with a $100-a-month penalty). Cross-border classes are those a " ++
            "parent-side non-resident holds with at most 30% held by non-arm's length Canadians, absent stuffing; the " ++
            "dividend time is when the parent controls, at most a year later. Paid-up capital ground under (2)(b) and " ++
            "(7) is reinstated for extra deemed dividends and for later returns. The (16) and (18) exceptions are " ++
            "lost for non-participating shares, pertinent loan repayments and engineered relationships; (16) and (24) " ++
            "do not protect property used in dumping; and partnerships and trusts are looked through. Proven: " ++
            "ordinary course amounts and indirect acquisitions at most 75% in affiliates are not investments; " ++
            "elections over three years late are never saved; both reinstatements are bounded by the grinds not yet " ++
            "reinstated; repaying a pertinent loan removes (18); the amount caught never exceeds the investment; and " ++
            "a class more than 30% Canadian-held is not cross-border."
          lean := [``DumpingRules.Transaction, ``DumpingRules.Transaction.isInvestment,
            ``DumpingRules.Pertinent, ``DumpingRules.lateElectionOk, ``DumpingRules.electionPenalty,
            ``DumpingRules.Pertinent.holds, ``DumpingRules.extensionAmount, ``DumpingRules.secondInvestmentA,
            ``DumpingRules.dividendTime, ``DumpingRules.ShareClass, ``DumpingRules.ShareClass.crossBorder,
            ``DumpingRules.qualifyingSubstitute, ``DumpingRules.sevenOff, ``DumpingRules.reinstate8,
            ``DumpingRules.reinstate9, ``DumpingRules.distributionShare, ``DumpingRules.shareOfReturn,
            ``DumpingRules.Exceptions, ``DumpingRules.Exceptions.sixteen, ``DumpingRules.Exceptions.eighteen,
            ``DumpingRules.dumpedAmount, ``DumpingRules.assumedDebtAmount, ``DumpingRules.memberShare,
            ``DumpingRules.trustShares, ``DumpingRules.ordinary_course_out, ``DumpingRules.below_75,
            ``DumpingRules.too_late, ``DumpingRules.reinstate8_le, ``DumpingRules.reinstate9_le,
            ``DumpingRules.repayment_no18, ``DumpingRules.caught_le, ``DumpingRules.over_30,
            ``DumpingRules.explain],
          uses := ["R171", "R172", "R292", "R313"] },
        { id := "R315", kind := .law, title := "Straddle losses deferred", citation := "ITA 18(17)-(23)"
          statement := "A loss on disposing of a position (shares, interests, commodities, currency, derivatives, qualifying " ++
            "debts and related obligations) held on income account, by a taxpayer other than a financial institution " ++
            "or mutual fund, is deferred to the extent of the unrecognized profit at the year end on its offsetting " ++
            "and successor positions (less their unrecognized losses and earlier chain losses), and released as that " ++
            "profit is recognized, unless the position hedges the holder's own production, the offsetting position is " ++
            "kept 30 days unhedged, or there is no tax purpose; correlated positions held for tax are offsetting; and " ++
            "a connected person's later-year profit stays unrecognized for its days after the transferor's year. " ++
            "Proven: the deferral never exceeds the loss; in the year of disposition the deduction and deferral add " ++
            "up to the loss; with no unrecognized profit the whole loss is deducted; and positions without a tax " ++
            "purpose, or on capital account, are outside."
          lean := [``StraddleLosses.Kind, ``StraddleLosses.Kind.counts, ``StraddleLosses.isPosition,
            ``StraddleLosses.Offset, ``StraddleLosses.Offset.holds, ``StraddleLosses.successor,
            ``StraddleLosses.Disposition, ``StraddleLosses.Disposition.deferred, ``StraddleLosses.YearEnd,
            ``StraddleLosses.deferredAt, ``StraddleLosses.schedule, ``StraddleLosses.stillUnrecognized,
            ``StraddleLosses.deferred_le, ``StraddleLosses.first_year, ``StraddleLosses.no_profit,
            ``StraddleLosses.no_purpose, ``StraddleLosses.capital_out, ``StraddleLosses.explain],
          uses := ["R194", "R250", "R314"] },
        { id := "R316", kind := .law, title := "Prepaid interest of corporations, partnerships and trusts", citation := "ITA 18(9.2)-(9.8)"
          statement := "A corporation's, partnership's or trust's interest for a year is the lesser of reasonable interest on " ++
            "the principal reduced by interest prepaid for later periods and by earlier years' undeducted interest, " ++
            "and the cumulative interest payable not yet deemed; prepayments and rate-reduction payments are interest " ++
            "of the periods they cover; on a settlement the undeducted excess reduces the principal for section 79 " ++
            "and the forgiven amount; and a prepayment beyond the present value of the interest it covers is a " ++
            "prepayment penalty. Proven: total deemed interest never exceeds total interest payable, and a prepayment " ++
            "at no more than present value has no penalty part."
          lean := [``PrepaidInterest.Year, ``PrepaidInterest.paraA, ``PrepaidInterest.run,
            ``PrepaidInterest.deemed, ``PrepaidInterest.excessAmount, ``PrepaidInterest.principalFor79,
            ``PrepaidInterest.presentValue, ``PrepaidInterest.overpayment, ``PrepaidInterest.total_le,
            ``PrepaidInterest.deemed_le, ``PrepaidInterest.fair_prepayment, ``PrepaidInterest.explain],
          uses := ["R49", "R137", "R315"] },
        { id := "R317", kind := .law, title := "Foreign share-for-share exchanges and SIFT wind-up exchanges", citation := "ITA 85.1(2.2), (4.1), (4.2), (5)-(8)"
          statement := "A resident's exchange of foreign-affiliate-eligible capital property shares of one foreign corporation " ++
            "for shares of another foreign corporation is at the vendor's cost, unless the vendor and the acquirer do " ++
            "not deal at arm's length, the vendor controls the acquirer afterwards, other consideration is received, " ++
            "or the vendor elects out; taxable Canadian property status carries for 60 months; partnership members " ++
            "and trusts in a plan of arrangement are looked through; and on a SIFT wind-up exchange of units for " ++
            "shares of a taxable Canadian corporation the unitholder disposes at cost amount, the corporation's cost " ++
            "is the contributions net of returns, and paid-up capital is ground by the excess of its increase over " ++
            "that amount. Proven: an exchange with no particulars rolls, boot breaks the roll, and the grind never " ++
            "exceeds the class's paid-up capital increase."
          lean := [``ForeignShareExchange.throughTrust, ``ForeignShareExchange.armsLengthMembers,
            ``ForeignShareExchange.nonArmsNonResident, ``ForeignShareExchange.Particular,
            ``ForeignShareExchange.Exchange, ``ForeignShareExchange.SiftUnit,
            ``ForeignShareExchange.siftGrind, ``ForeignShareExchange.siftApplies,
            ``ForeignShareExchange.rolls_nil, ``ForeignShareExchange.boot_breaks,
            ``ForeignShareExchange.grind_le, ``ForeignShareExchange.cost_le, ``ForeignShareExchange.explain],
          uses := ["R184", "R316"] },
        { id := "R318", kind := .law, title := "Corporations becoming resident: immigration dividends and paid-up capital", citation := "ITA 128.1(1)(a), (c.1)-(c.3), (1.1)-(3)"
          statement := "A corporation becoming resident in Canada has a year-end, is deemed to receive a dividend on shares of " ++
            "Canadian corporations equal to their value over paid-up capital (and the accrued gain on unprotected " ++
            "taxable Canadian property), looking through trusts and partnerships; each class's paid-up capital is " ++
            "brought down to, or on election up to, its share by value of the net cost of the corporation's property, " ++
            "an increase being a dividend to its holders, and later corrected for 84(3) dividends; and, when " ++
            "controlled by a non-resident parent, its paid-up capital is ground by the value of foreign affiliates it " ++
            "brings in, any excess being a Part XIII dividend to the parents. Proven: a negative adjustment, or any " ++
            "adjustment with the election, leaves the class at its share of net cost; and the affiliates' value is " ++
            "exactly split between the grind and the dividend."
          lean := [``CorporateImmigration.yearEnds, ``CorporateImmigration.trustDisposes,
            ``CorporateImmigration.CanadianShare, ``CorporateImmigration.throughConduit,
            ``CorporateImmigration.ShareClass, ``CorporateImmigration.Immigrant,
            ``CorporateImmigration.Correction, ``CorporateImmigration.Pushdown,
            ``CorporateImmigration.down_to_target, ``CorporateImmigration.elected_target,
            ``CorporateImmigration.grind_plus_dividend, ``CorporateImmigration.grind_le_puc,
            ``CorporateImmigration.explain],
          uses := ["R86", "R216", "R317"] },
        { id := "R319", kind := .law, title := "Thin capitalization of non-residents and trusts; benefit plans abroad; borrowing for registered plans", citation := "ITA 18(5.2)-(5.4), (10), (11)"
          statement := "A non-resident is a specified shareholder or beneficiary of itself; its equity amount counts property " ++
            "partly used in its Canadian business in proportion to that use and a partner's share of partnership " ++
            "property by its share of the partnership's debts; a resident trust may designate interest to a " ++
            "non-resident, to the extent denied by 18(4) or included under 12(1)(l.1), as trust income paid to a " ++
            "beneficiary; contributions to employee benefit plans for non-resident employees working abroad or for " ++
            "recent arrivals with non-resident custodians escape 18(1)(o); and interest on money borrowed for " ++
            "registered plans and similar accounts is not deductible. Proven: the counted cost never exceeds the " ++
            "cost, and the designation never exceeds the denied and included interest."
          lean := [``ThinCapAttribution.specified, ``ThinCapAttribution.Property,
            ``ThinCapAttribution.partnershipShare, ``ThinCapAttribution.equityAmount,
            ``ThinCapAttribution.businessCost_le, ``ThinCapAttribution.share_le,
            ``ThinCapAttribution.designable, ``ThinCapAttribution.designate,
            ``ThinCapAttribution.designate_le, ``ThinCapAttribution.Contribution, ``ThinCapAttribution.Use,
            ``ThinCapAttribution.interestAllowed, ``ThinCapAttribution.tfsa_blocked,
            ``ThinCapAttribution.explain],
          uses := ["R288", "R318"] },
        { id := "R320", kind := .law, title := "Excess capacity after a loss restriction event, farm losses used elsewhere, non-residents' losses", citation := "ITA 111(5.01), (6), (7), (9), (11)"
          statement := "After a loss restriction event, any taxpayer's cumulative unused excess capacity ignores the subject's " ++
            "excess, absorbed and transferred capacity of years ending before; a farm loss added to land's cost on " ++
            "its sale or used under section 101 is not a loss; a non-resident's losses are computed from its Canadian " ++
            "employment, non-treaty-protected Canadian businesses and taxable Canadian property, and 115(1)(a) income " ++
            "only (for the non-resident part of a section 114 year); and a partner shares a partnership's fuel tax " ++
            "rebate by income. Proven: the subject's own earlier capacity is wiped out, a farm loss never grows, and " ++
            "foreign losses never count."
          lean := [``LossRules.Capacity, ``LossRules.cumulative, ``LossRules.plain, ``LossRules.wiped,
            ``LossRules.farmLossRemaining, ``LossRules.farm_le, ``LossRules.Source, ``LossRules.Item,
            ``LossRules.nonResidentLoss, ``LossRules.foreign_ignored, ``LossRules.rebateShare,
            ``LossRules.explain],
          uses := ["R71", "R109", "R144", "R319"] },
        { id := "R321", kind := .law, title := "Tax on repurchases of equity", citation := "ITA 183.3, 183.4"
          statement := "A covered entity (a listed resident corporation other than a mutual fund corporation, a REIT, or a SIFT " ++
            "or SIFT-like trust or partnership) pays 2% of the fair market value of equity, other than substantive " ++
            "debt, it (or a specified affiliate, other than a dealer acting as agent or an employee plan) redeems, " ++
            "acquires or cancels in the year outside reorganization transactions, plus the non-equity part of " ++
            "share-exchange and amalgamation reorganizations, less equity issued in qualifying issuances for cash, to " ++
            "employees or for active business property; nothing if the gross is under $1,000,000 (prorated for short " ++
            "years); transactions whose primary purpose is to reduce the base are counted anyway. Proven: below the " ++
            "threshold or not covered, no tax; never more than 2% of the gross; a buyback matched by qualifying " ++
            "issuances is untaxed."
          lean := [``RepurchaseTax.Kind, ``RepurchaseTax.covered, ``RepurchaseTax.substantiveDebt,
            ``RepurchaseTax.specifiedAffiliate, ``RepurchaseTax.Reorg, ``RepurchaseTax.Acquirer,
            ``RepurchaseTax.Buyback, ``RepurchaseTax.Issue, ``RepurchaseTax.Issuance, ``RepurchaseTax.Year,
            ``RepurchaseTax.below_threshold, ``RepurchaseTax.not_covered, ``RepurchaseTax.tax_le,
            ``RepurchaseTax.matched, ``RepurchaseTax.returnDays, ``RepurchaseTax.explain],
          uses := ["R263", "R270", "R320"] },
        { id := "R322", kind := .law, title := "Additional tax on banks and life insurers; the Canada Recovery Dividend", citation := "ITA 123.6, 191.5"
          statement := "A bank, a life insurer carrying on business in Canada, or a financial institution related to one adds " ++
            "1.5% of its taxable income above $100 million (prorated for a short year, or its least allocation within " ++
            "a related group, nil without one) to its Part I tax, with deductions for payments to related non-members " ++
            "made to reduce it added back; and, for 2022, pays 15% of its average 2020 and 2021 taxable income " ++
            "(prorated where several years exceed 365 days) above $1 billion (or its allocation), in five equal " ++
            "annual instalments. Proven: a stand-alone member at or under $100 million pays no additional tax, a " ++
            "related member without an allocation pays on all its income, and the five instalments add up to the tax."
          lean := [``BankSurtax.member, ``BankSurtax.deduction, ``BankSurtax.surtaxBase, ``BankSurtax.surtax,
            ``BankSurtax.validAllocation, ``BankSurtax.unrelated_small, ``BankSurtax.related_unallocated,
            ``BankSurtax.Year, ``BankSurtax.yearIncome, ``BankSurtax.recoveryDividend,
            ``BankSurtax.instalment, ``BankSurtax.instalments_sum, ``BankSurtax.explain],
          uses := ["R44", "R231", "R321"] },
        { id := "R323", kind := .law, title := "Clean hydrogen credit: modelling, revised plans, capital cost, tolerance and recapture", citation := "ITA 127.48(4)-(15), (16.1), (19)-(32)"
          statement := "The clean hydrogen credit needs its form within a year of the filing-due date (or by 2026); property is " ++
            "acquired when available for use; carbon intensity is modelled with own generation and power purchase " ++
            "agreements consumed first and deemed above 4.5 on other sources or sold attributes; a revised plan is " ++
            "required on material changes, disqualifying the project if not filed or confirmed; capital cost is net " ++
            "of other credits, assistance, preliminary work and unpaid amounts, shared by expected use and split " ++
            "between hydrogen and ammonia; no recovery within 0.5 of expected intensity; and a property converted, " ++
            "exported or disposed of within 20 years recaptures the unrecovered credit in proportion to proceeds or " ++
            "value over cost, except on a joint project-sale election. Proven: the electricity mix adds up, the " ++
            "shared cost never exceeds cost, the recapture never exceeds the unrecovered credit and is all of it on a " ++
            "sale at cost or more."
          lean := [``HydrogenRules.formTimely, ``HydrogenRules.acquiredAt, ``HydrogenRules.Triggers,
            ``HydrogenRules.intensity, ``HydrogenRules.electricityMix, ``HydrogenRules.prorated20,
            ``HydrogenRules.mix_total, ``HydrogenRules.Revision, ``HydrogenRules.revised,
            ``HydrogenRules.Cost, ``HydrogenRules.shared_le, ``HydrogenRules.laterCost,
            ``HydrogenRules.memberShare, ``HydrogenRules.creditAllowed, ``HydrogenRules.recovery,
            ``HydrogenRules.within_tolerance, ``HydrogenRules.laterExpected, ``HydrogenRules.Disposal,
            ``HydrogenRules.recapture_le, ``HydrogenRules.full_recapture, ``HydrogenRules.formerMemberLimit,
            ``HydrogenRules.explain],
          uses := ["R201", "R322"] },
        { id := "R324", kind := .law, title := "Clean electricity credit: leaseholds, capital cost, compliance, related transfers and temporary failures", citation := "ITA 127.491(4)-(14), (19)-(36)"
          statement := "A nuclear leasehold is the property for the clean electricity credit; a late form counts within a year " ++
            "(or by 2026); property is acquired when available for use; capital cost excludes other clean credits, " ++
            "section 21 interest, preliminary work, and property sharing a CCUS or hydrogen credit, and is net of " ++
            "assistance and unpaid amounts; property in substantial environmental non-compliance does not qualify; " ++
            "natural gas systems report for 20 years with a 4%-a-year penalty for late reports; and there is no " ++
            "recapture on a transfer to a related qualifying entity or for unabated running caused by a system " ++
            "failure beyond control. Proven: the net cost never exceeds cost, the penalty never exceeds the credits, " ++
            "and a related transfer recaptures nothing."
          lean := [``ElectricityRules.Leasehold, ``ElectricityRules.formTimely, ``ElectricityRules.acquiredAt,
            ``ElectricityRules.Cost, ``ElectricityRules.net_le, ``ElectricityRules.laterCost,
            ``ElectricityRules.memberShare, ``ElectricityRules.reportPenalty, ``ElectricityRules.penalty_le,
            ``ElectricityRules.reportDue, ``ElectricityRules.Event, ``ElectricityRules.related_none,
            ``ElectricityRules.formerMemberLimit, ``ElectricityRules.explain],
          uses := ["R203", "R323"] },
        { id := "R325", kind := .law, title := "Clean technology credit: leaseholds, filing, non-compliance, failures, timing and partnership recapture", citation := "ITA 127.45(1.1), (3), (5.1), (5.2), (7)-(9), (14)-(20)"
          statement := "A small nuclear leasehold is the property for the clean technology credit; the form is due within a year " ++
            "of the filing-due date (or by 2026); property in substantial environmental non-compliance does not " ++
            "qualify; unabated running caused by a failure beyond the taxpayer's control is not a non-clean use; " ++
            "repaid assistance and cost paid more than 180 days after year-end are new property; and on a " ++
            "partnership's disposition, conversion or export within 10 years each member adds its share of the lesser " ++
            "of the credit included and the credit percentage of proceeds or value, a former member's joint liability " ++
            "limited to its credits. Proven: the partnership amount never exceeds the credit included."
          lean := [``TechnologyRules.leaseholdCost, ``TechnologyRules.leaseholdProceeds,
            ``TechnologyRules.formTimely, ``TechnologyRules.qualifies, ``TechnologyRules.nonCleanUse,
            ``TechnologyRules.costNow, ``TechnologyRules.laterCost, ``TechnologyRules.memberShare,
            ``TechnologyRules.PartnershipEvent, ``TechnologyRules.amount_le,
            ``TechnologyRules.formerMemberLimit, ``TechnologyRules.explain],
          uses := ["R200", "R324"] },
        { id := "R326", kind := .law, title := "CCUS credit: development and refurbishment credits, qualified expenditures, storage jurisdictions", citation := "ITA 127.44(3)-(11), (13)-(17)"
          statement := "The cumulative CCUS development credit is the specified percentage of qualified expenditures before " ++
            "commercial operations, and the refurbishment credit that of later ones, capped at 10% of the earlier; " ++
            "qualified expenditures exclude amounts before 2022 or after 2040, used, already-credited or " ++
            "otherwise-credited property, preliminary work, section 21 interest and property flipped in the year, are " ++
            "net of non-government assistance, and are incurred in the later of the expense and acquisition (or " ++
            "import) years; a revised plan is required on a fall of more than five points or a ministerial request, " ++
            "the projected percentage nil while overdue; British Columbia, Saskatchewan and Alberta are designated " ++
            "storage jurisdictions, others from designation until a revocation at least 30 days out, with storage " ++
            "grandfathered from earlier expenditures. Proven: post-commercial expenditures never exceed 10% of " ++
            "pre-commercial ones, and an overdue plan yields no credit."
          lean := [``CcusRules.Spend, ``CcusRules.postCommercialAllowed, ``CcusRules.post_capped,
            ``CcusRules.development, ``CcusRules.refurbishment, ``CcusRules.revisionRequired,
            ``CcusRules.projected, ``CcusRules.overdue_no_credit, ``CcusRules.Jurisdiction,
            ``CcusRules.revocationEffective, ``CcusRules.storageCounts, ``CcusRules.memberShare,
            ``CcusRules.creditAllowed, ``CcusRules.formAccepted, ``CcusRules.explain],
          uses := ["R202", "R325"] },
        { id := "R327", kind := .law, title := "Clean technology manufacturing credit: critical mineral certification, cost, transfers and partnerships", citation := "ITA 127.49(2.1)-(8), (13)-(19)"
          statement := "The clean technology manufacturing credit on critical mineral extraction property is nil without an " ++
            "independent certification that it serves a particular site under a plan primarily targeting qualifying " ++
            "materials by the value of expected outputs, valued by the elected fair market value or safe harbour " ++
            "price method; the form is due within a year of the filing-due date (or by 2026); capital cost excludes " ++
            "other credited amounts and section 21 interest and is net of assistance; there is no recapture on a " ++
            "related transfer for a CTM use; and a partnership's members add their shares of the lesser of the credit " ++
            "included and the credit percentage of proceeds or value. Proven: the capital cost never exceeds cost and " ++
            "the partnership amount never exceeds the credit included."
          lean := [``ManufacturingRules.Method, ``ManufacturingRules.Output,
            ``ManufacturingRules.qualifyingValue, ``ManufacturingRules.totalValue,
            ``ManufacturingRules.primarilyTargets, ``ManufacturingRules.miningCredit,
            ``ManufacturingRules.formTimely, ``ManufacturingRules.acquiredAt,
            ``ManufacturingRules.capitalCost, ``ManufacturingRules.cost_le, ``ManufacturingRules.laterCost,
            ``ManufacturingRules.memberShare, ``ManufacturingRules.recaptureApplies,
            ``ManufacturingRules.partnershipAmount, ``ManufacturingRules.partnership_le,
            ``ManufacturingRules.formerMemberLimit, ``ManufacturingRules.explain],
          uses := ["R204", "R326"] },
        { id := "R328", kind := .law, title := "FAPI stub periods, blocked currency, foreign tax credit generators and carried-over cost adjustments", citation := "ITA 91(1.1)-(1.4), (2), (3), (4.1)-(4.7), (6), (7)"
          statement := "A foreign affiliate's year ends just before an acquisition of control (where 95(2)(f.1) excludes its " ++
            "accrued FAPI from the acquirer) or a change in the taxpayer's aggregate participating percentage not " ++
            "matched by related Canadian taxpayers, or on an elected disposition by the taxpayer or a controlled " ++
            "affiliate, if a FAPI inclusion would arise; a reserve may be allowed for blocked currency and is added " ++
            "back the next year; foreign accrual tax is denied where any specified owner is treated abroad as owning " ++
            "less of a pertinent entity or a lesser partnership share, or its shares pay deductible dividends, except " ++
            "for differences only of entity classification or partnership income computation; and section 92 " ++
            "adjustments carry over to non-arm's-length and partnership transferees for 91(5). Proven: no inclusion " ++
            "means no stub period, the reserve never exceeds the inclusion, and without a mismatch the foreign " ++
            "accrual tax stands."
          lean := [``FapiTiming.Event, ``FapiTiming.stubPeriod, ``FapiTiming.needs_inclusion,
            ``FapiTiming.Years, ``FapiTiming.years, ``FapiTiming.aggregatePercentage, ``FapiTiming.connected,
            ``FapiTiming.reserve, ``FapiTiming.netInclusion, ``FapiTiming.reserve_le, ``FapiTiming.Holding,
            ``FapiTiming.foreignAccrualTax, ``FapiTiming.no_mismatch, ``FapiTiming.inherited,
            ``FapiTiming.fromPartnership, ``FapiTiming.explain],
          uses := ["R173", "R327"] },
        { id := "R329", kind := .law, title := "Foreign affiliate dividends, returns of capital, upstream loan continuity, bank deposits and cost reductions", citation := "ITA 90(1)-(5), (6.1), (6.11), (8.01), (8.1), 92(1.1)-(6)"
          statement := "Dividends from non-resident corporations are income; a foreign affiliate's distribution is a dividend " ++
            "only if pro rata on a class and not on a liquidation, redemption or elected qualifying return of " ++
            "capital; upstream loans carry through amalgamations and wind-ups; arm's length with partnerships " ++
            "requires every member; a bank affiliate's upstream deposits are deemed loans of 90% of average peaks " ++
            "less excess liquidity and last year's cushion, negative amounts repaying earlier deemed loans oldest " ++
            "first; and affiliate shares' cost is reduced by pre-acquisition surplus dividends net of foreign tax and " ++
            "113(2) deductions, with partnership members adding them to proceeds or gains. Proven: an elected return " ++
            "of capital is not a dividend, and the partnership proceeds addition never exceeds the net deductions."
          lean := [``AffiliateDistributions.Occasion, ``AffiliateDistributions.Distribution,
            ``AffiliateDistributions.inclusion, ``AffiliateDistributions.electionValid,
            ``AffiliateDistributions.return_of_capital, ``AffiliateDistributions.successorShare,
            ``AffiliateDistributions.armsLength, ``AffiliateDistributions.bankDeemedLoan,
            ``AffiliateDistributions.repay, ``AffiliateDistributions.Share,
            ``AffiliateDistributions.interestAddition, ``AffiliateDistributions.shareGain,
            ``AffiliateDistributions.addition_le, ``AffiliateDistributions.explain],
          uses := ["R173", "R213", "R328"] },
        { id := "R330", kind := .law, title := "Foreign tax credit restrictions: soak-up taxes, no-profit and short holdings, hybrids, oil and gas", citation := "ITA 126(1.1), (4)-(5), (6), (8), (9)"
          statement := "Foreign tax imposed only because of the Canadian credit, on property bought with no expectation of " ++
            "economic profit, or on partnership income allocated less to the member abroad (other than through " ++
            "computation, allocation or classification differences) does not count; on shares and debts held a year " ++
            "or less, withholding-type tax counts only up to the Canadian rate on the economic gain, prorated, with " ++
            "synthetic dispositions restarting the holding period; a foreign oil and gas business is deemed to pay " ++
            "its production tax up to the Canadian rate on its income less income tax paid; each country and certain " ++
            "taxed portions are separate sources; and authorized foreign banks, partnership dividends and resource " ++
            "deductions are adjusted. Proven: counted tax never exceeds the tax, and the short-holding cap never " ++
            "exceeds the year's tax."
          lean := [``ForeignTaxRestrictions.ForeignTax, ``ForeignTaxRestrictions.counted_le,
            ``ForeignTaxRestrictions.Kind, ``ForeignTaxRestrictions.rateA, ``ForeignTaxRestrictions.Holding,
            ``ForeignTaxRestrictions.allowed_le, ``ForeignTaxRestrictions.periodStart,
            ``ForeignTaxRestrictions.oilAndGas, ``ForeignTaxRestrictions.separateSource,
            ``ForeignTaxRestrictions.partnershipDividendSource, ``ForeignTaxRestrictions.bankDenominator,
            ``ForeignTaxRestrictions.resourceDeduction, ``ForeignTaxRestrictions.explain],
          uses := ["R174", "R329"] },
        { id := "R331", kind := .law, title := "The mark-to-market election for derivatives", citation := "ITA 10.1"
          statement := "A taxpayer may elect to mark its eligible derivatives (income-account swaps, forwards, futures, options " ++
            "and the like with audited GAAP statements or a readily ascertainable value) to market at each year-end, " ++
            "as mark-to-market property for a financial institution; revocation needs the Minister, and a later " ++
            "election applies from the next year; on the first election year, unmarked derivatives are marked but the " ++
            "transition profit or loss is deferred to actual disposition; without the election, no similar method may " ++
            "be used. Proven: successive marks add up to the total change in value, and the deferred transition plus " ++
            "the later gain equal the whole gain."
          lean := [``DerivativesMarkToMarket.Election, ``DerivativesMarkToMarket.Agreement,
            ``DerivativesMarkToMarket.Position, ``DerivativesMarkToMarket.Transition,
            ``DerivativesMarkToMarket.transition_total, ``DerivativesMarkToMarket.marks_add,
            ``DerivativesMarkToMarket.methodAllowed, ``DerivativesMarkToMarket.explain],
          uses := ["R148", "R241", "R330"] },
        { id := "R332", kind := .law, title := "Part XIII: foreign share lending, films, actors' corporations, the dealers' tax and coupon stripping", citation := "ITA 212(2.1), (5), (5.2), (5.3), (19)-(23)"
          statement := "Compensation payments on loans of foreign shares that are fully collateralized or at arm's length bear " ++
            "no dividend withholding; film and television rights used in Canada bear 25%; an actor's corporation's " ++
            "payment to the actor is taxed only on its excess; the Minister may reduce withholding for hardship; a " ++
            "registered securities dealer pays a daily tax of 25% of the prescribed rate on non-residents' cash under " ++
            "designated government-securities lending arrangements beyond its offsets and capital cushion; and " ++
            "interest stripped to a lower-taxed coupon holder from a debt to a non-arm's-length non-resident is " ++
            "partly deemed paid to the creditor. Proven: a fully covered day bears no tax, and the deemed interest " ++
            "restores the creditor-level tax."
          lean := [``WithholdingRest.dividendExempt, ``WithholdingRest.filmTax,
            ``WithholdingRest.actorTaxable, ``WithholdingRest.withholding, ``WithholdingRest.designated,
            ``WithholdingRest.Day, ``WithholdingRest.monthTax, ``WithholdingRest.covered_no_tax,
            ``WithholdingRest.publiclyOffered, ``WithholdingRest.strippedInterest, ``WithholdingRest.restores,
            ``WithholdingRest.explain],
          uses := ["R82", "R331"] },
        { id := "R333", kind := .law, title := "Patronage dividends: non-arm's-length customers, allocations, member income, payments, marketing boards", citation := "ITA 135(1.1), (4), (6), (8)"
          statement := "Payments to non-arm's-length customers are deductible only by cooperatives, credit unions or as " ++
            "prescribed; an allocation in proportion to patronage is credited in time, at the same rate to all " ++
            "members (or all customers) by quantity, quality or value, and held out; income from business with " ++
            "members is income times their share of business by value; payments include shares or certificates " ++
            "matched by redemptions, amounts applied to members' liabilities and 56(2) transfers, measured before " ++
            "withholding; and sales through marketing boards count as the member's. Proven: member income never " ++
            "exceeds income."
          lean := [``PatronageRules.nonArmsCounts, ``PatronageRules.Credit, ``PatronageRules.sameRate,
            ``PatronageRules.allocations, ``PatronageRules.memberIncome, ``PatronageRules.memberIncome_le,
            ``PatronageRules.Form, ``PatronageRules.paid, ``PatronageRules.gross,
            ``PatronageRules.throughBoard, ``PatronageRules.explain],
          uses := ["R227", "R332"] },
        { id := "R334", kind := .law, title := "Mortgage investment corporations", citation := "ITA 130.1"
          statement := "A mortgage investment corporation, a widely held Canadian corporation only investing its funds, without " ++
            "foreign property, with at least half its property in residential mortgages, insured deposits and cash, " ++
            "at most a quarter in real property, and leverage within three (or, with two thirds in such property, " ++
            "five) times equity, deducts ordinary dividends paid in the year or 90 days after and half its capital " ++
            "gains dividends; its shareholders receive interest, or capital gains on elected capital gains dividends " ++
            "up to twice its taxed capital gains. Proven: paying out all income and gains as dividends deducts all " ++
            "its taxable income."
          lean := [``MortgageInvestment.Shareholder, ``MortgageInvestment.Corp,
            ``MortgageInvestment.capitalGainsRoom, ``MortgageInvestment.deduction,
            ``MortgageInvestment.Character, ``MortgageInvestment.character, ``MortgageInvestment.flow_through,
            ``MortgageInvestment.explain],
          uses := ["R254", "R333"] },
        { id := "R335", kind := .law, title := "Pre-1972 exploration expenses, foreign allocations, dealers, joint exploration corporations, trust LREs", citation := "ITA 66(1), (3), (4.1)-(4.3), (5), (10.4), (11.5), (11.6), (15.1)"
          statement := "A principal-business corporation deducts pre-1972 Canadian exploration and development expenses up to " ++
            "its income net of intercorporate dividend deductions, others as they choose; foreign exploration " ++
            "deductions are allocated among countries reasonably; dealers in resource rights get no resource " ++
            "deductions; expenses renounced by a joint exploration corporation reduce the cost of what the payer " ++
            "received, any excess being a capital gain or entering 59(3.2); and a trust subject to a loss restriction " ++
            "event becomes a successor of its own resource pools, its partnership property and production income " ++
            "measured by its wind-up share. Proven: the deduction never exceeds the pool, and a renunciation is split " ++
            "exactly between cost reduction and gain."
          lean := [``ExplorationRules.principalBusiness, ``ExplorationRules.other,
            ``ExplorationRules.resourceDeductionsAllowed, ``ExplorationRules.pbc_le,
            ``ExplorationRules.allocate, ``ExplorationRules.Consideration, ``ExplorationRules.Renunciation,
            ``ExplorationRules.renounce, ``ExplorationRules.capital_split,
            ``ExplorationRules.affiliatedThroughout, ``ExplorationRules.deemedHolding,
            ``ExplorationRules.productionIncome, ``ExplorationRules.laterSuccessor,
            ``ExplorationRules.counted, ``ExplorationRules.explain],
          uses := ["R169", "R290", "R334"] },
        { id := "R336", kind := .law, title := "Foreign bank affiliates converting to branches", citation := "ITA 142.7"
          statement := "A Canadian affiliate of an entrant bank may, by valid joint election within the window after the 534(1) " ++
            "order, roll eligible property into the branch under section 85 (without 85(1)(e.2)), the agreed amount " ++
            "being its value for the benefit rules; pass its reserves, specified debt obligations and mark-to-market " ++
            "positions to the bank; have assumed debts valued at principal (foreign currency at historical rates, the " ++
            "affiliate realizing no exchange result); pay dividends that are not taxable dividends but enter the " ++
            "bank's branch-tax base, less the value over the agreed amount of property transferred; and on " ++
            "dissolution hand over its undeducted Canadian business losses and net capital losses, streamed or lost " ++
            "after an acquisition of control. Proven: no benefit is added to the rolled amount, which never exceeds " ++
            "value, and the reserve add-back moves whole."
          lean := [``ForeignBankBranch.Affiliate, ``ForeignBankBranch.Affiliate.canadianAffiliate,
            ``ForeignBankBranch.Election.valid, ``ForeignBankBranch.entrantBank,
            ``ForeignBankBranch.windowEnd, ``ForeignBankBranch.Election, ``ForeignBankBranch.compliedOn,
            ``ForeignBankBranch.rolloverApplies, ``ForeignBankBranch.proceeds, ``ForeignBankBranch.shortfall,
            ``ForeignBankBranch.no_benefit, ``ForeignBankBranch.rolled_le, ``ForeignBankBranch.debtContinuity,
            ``ForeignBankBranch.mtmTransfer, ``ForeignBankBranch.toBank, ``ForeignBankBranch.reserves_whole,
            ``ForeignBankBranch.assumptionValue, ``ForeignBankBranch.affiliateFx, ``ForeignBankBranch.bankFx,
            ``ForeignBankBranch.dividendApplies, ``ForeignBankBranch.branchAddition,
            ``ForeignBankBranch.unrestricted, ``ForeignBankBranch.restrictedDeductible,
            ``ForeignBankBranch.netCapital, ``ForeignBankBranch.lossYear, ``ForeignBankBranch.disregarded,
            ``ForeignBankBranch.debtLossContinuity, ``ForeignBankBranch.explain],
          uses := ["R17", "R109", "R178", "R335"] },
        { id := "R337", kind := .law, title := "Qualifying environmental trusts", citation := "ITA 211.6, 107.3, 127.41, 12(1)(z.1), (z.2), 20(1)(ss), (tt)"
          statement := "A reclamation trust for a mine, pit, waste site or (after 2011) pipeline, with Crown or licensed " ++
            "trustees and required by a timely contract, law or order, qualifies unless excluded (wells, borrowing, " ++
            "unsecured obligations, investments outside 204 as the rules for its vintage allow, prohibited " ++
            "investments, opting out, or a past lapse); it pays Part XII.4 tax at the 123(1)(a) rate less the general " ++
            "rate reduction and abatement (15%) on its income, which its beneficiaries include by reasonable share, " ++
            "with distributions and cessation at value; contributions and interest purchases are deductible and " ++
            "receipts and interest sales income; and each beneficiary gets the trust's tax in proportion as a credit " ++
            "against Part I tax, the excess refunded. Proven: a beneficiary's credit never exceeds the trust's tax, " ++
            "and the credit is deducted and refunded at most once."
          lean := [``EnvironmentalTrust.Site.qualifying, ``EnvironmentalTrust.Holding.prohibited,
            ``EnvironmentalTrust.Trust, ``EnvironmentalTrust.Trust.timelyRequirement,
            ``EnvironmentalTrust.Trust.excluded, ``EnvironmentalTrust.Trust.qualifies,
            ``EnvironmentalTrust.qetRateBp, ``EnvironmentalTrust.tax, ``EnvironmentalTrust.shares,
            ``EnvironmentalTrust.distribute, ``EnvironmentalTrust.ceaseReceipt,
            ``EnvironmentalTrust.Beneficiary.inclusions, ``EnvironmentalTrust.Beneficiary.deductions,
            ``EnvironmentalTrust.creditFrom, ``EnvironmentalTrust.credit, ``EnvironmentalTrust.deduction,
            ``EnvironmentalTrust.refund, ``EnvironmentalTrust.creditFrom_le, ``EnvironmentalTrust.used_once,
            ``EnvironmentalTrust.explain],
          uses := ["R44", "R336"] },
        { id := "R338", kind := .law, title := "Emissions allowances and emissions obligations", citation := "ITA 27.1; 248(1) emissions allowance, emissions obligation"
          statement := "Emissions allowances held in a business are valued at cost, identical allowances averaged on each " ++
            "acquisition; an allowance surrendered to settle an obligation is disposed of at cost; the deduction for " ++
            "an obligation is capped at the cost of the allowances used or held for it plus the shortfall at year-end " ++
            "value, and comes back into income the next year if the obligation is unsettled; and before a loss " ++
            "restriction event the allowances are written down to the lower of cost and value. Proven: averaging " ++
            "never creates cost, surrender gives no gain, the write-down only lowers cost, the deduction never " ++
            "exceeds the cap, and an unsettled deduction reverses whole."
          lean := [``EmissionsAllowances.Pool, ``EmissionsAllowances.Pool.acquire,
            ``EmissionsAllowances.surrenderProceeds, ``EmissionsAllowances.sale,
            ``EmissionsAllowances.yearEndValue, ``EmissionsAllowances.lossRestriction,
            ``EmissionsAllowances.acquire_le, ``EmissionsAllowances.surrender_no_gain,
            ``EmissionsAllowances.lossRestriction_le, ``EmissionsAllowances.Obligation,
            ``EmissionsAllowances.Obligation.cap, ``EmissionsAllowances.Obligation.deduction,
            ``EmissionsAllowances.Obligation.reversal, ``EmissionsAllowances.deduction_le_cap,
            ``EmissionsAllowances.unsettled_reverses, ``EmissionsAllowances.explain],
          uses := ["R109", "R337"] },
        { id := "R339", kind := .law, title := "Insurers' property and business transfers", citation := "ITA 138(11.1), (11.3) to (11.94)"
          statement := "Insurers' properties are identical only within the same kind of designated insurance property; property " ++
            "moving into or out of designated insurance property is disposed of at value at the start of the year, " ++
            "losses on non-debt property waiting for an actual disposition; an insurer transferring a Canadian " ++
            "insurance business to a qualified related corporation by timely joint election rolls it over at cost " ++
            "amount (or under 85(1) where the non-share consideration, counting assumed obligations at their " ++
            "reserves, exceeds that), its share costs allocated, the transferee's paid-up capital ground and " ++
            "contributed surplus restricted, depreciable property keeping its capital cost, and reserves passing to " ++
            "the transferee; a non-resident starting a Canadian business takes its maximum reserves into income and " ++
            "steps up its property; a business sale has a deemed year-end; and a foreclosing insurer takes the " ++
            "property at value, realizes on the claim and claims no reserve. Proven: the rollover is at cost and a " ++
            "preferred class never costs more than its value."
          lean := [``InsuranceTransfers.identical, ``InsuranceTransfers.Change, ``InsuranceTransfers.change,
            ``InsuranceTransfers.Transfer, ``InsuranceTransfers.Transfer.timely,
            ``InsuranceTransfers.Transfer.applies, ``InsuranceTransfers.Transfer.boot,
            ``InsuranceTransfers.Transfer.uses85, ``InsuranceTransfers.Transfer.proceeds,
            ``InsuranceTransfers.preferredCost, ``InsuranceTransfers.commonCost,
            ``InsuranceTransfers.pucGrind, ``InsuranceTransfers.pucAddBack, ``InsuranceTransfers.depreciable,
            ``InsuranceTransfers.contributedSurplus, ``InsuranceTransfers.atCost,
            ``InsuranceTransfers.preferredCost_le, ``InsuranceTransfers.transfereeInclusion,
            ``InsuranceTransfers.start, ``InsuranceTransfers.sale, ``InsuranceTransfers.foreclose,
            ``InsuranceTransfers.reserveAllowed, ``InsuranceTransfers.explain],
          uses := ["R17", "R252", "R253", "R338"] },
        { id := "R340", kind := .law, title := "Insurers carrying on business in and outside Canada", citation := "ITA 138(1), (2)-(2.6), (4.01), (4.4)-(4.6), (5), (5.1), (8), (10), (15); 138(12) designated foreign insurance business"
          statement := "Anyone undertaking insurance risks carries on an insurance business; a multinational Canadian life " ++
            "insurer or a non-resident insurer counts only its Canadian business and the revenue and gains of " ++
            "designated insurance property; a foreign business not more than 90% arm's length foreign risk is " ++
            "designated, bringing its specified Canadian risks (including those deemed by 95(2)(a.21) or an avoidance " ++
            "purpose, and ceding income) into the Canadian business and its affiliates' arrangements into non-active " ++
            "income; carrying costs of idle land and construction are capitalized, also through affiliates; interest " ++
            "is deductible only for designated property and policy deposits; and foreign tax on a life insurer's " ++
            "insurance business gets no relief. Proven: undesignated property changes nothing in the Canadian " ++
            "computation, and the interest allowed never exceeds the interest paid."
          lean := [``MultinationalInsurers.insuranceBusiness, ``MultinationalInsurers.Insurer.split,
            ``MultinationalInsurers.investmentRevenue, ``MultinationalInsurers.gains,
            ``MultinationalInsurers.markToMarketRules, ``MultinationalInsurers.undesignated_ignored,
            ``MultinationalInsurers.designatedForeign, ``MultinationalInsurers.InsuredRisk.specifiedCanadian,
            ``MultinationalInsurers.treatment, ``MultinationalInsurers.addedToCanada,
            ``MultinationalInsurers.Period.included, ``MultinationalInsurers.Period.addedTo,
            ``MultinationalInsurers.completed, ``MultinationalInsurers.interestDeductible,
            ``MultinationalInsurers.premiumReserveAllowed, ``MultinationalInsurers.foreignTaxRelief,
            ``MultinationalInsurers.interest_le, ``MultinationalInsurers.explain],
          uses := ["R252", "R339"] },
        { id := "R341", kind := .law, title := "The IFRS 17 transition: signs, reporting, excluded policies and continuity", citation := "ITA 138(12.1)-(12.3), (17.1), (20)-(25)"
          statement := "Insurance contract balances are signed by how they are reported (reversed for reinsurance held); " ++
            "reported amounts come from IFRS statements, the accepted or a consistent non-consolidated balance sheet, " ++
            "or are nil; the IFRS reserve transition amount is computed without excluded policies, net of acquisition " ++
            "costs 18(9.02) denied; a parent on a wind-up, a new corporation on an amalgamation and a related " ++
            "transferee of an insurance business continue the five-year reversal; and otherwise a discontinued " ++
            "business takes the unreversed balance into its last year, an insurer ceasing to exist being treated as " ++
            "ceasing the business at the latest just before its last year-end. Proven: the insurer's and successor's " ++
            "reversals together are exactly the original schedule, and discontinuance completes the reversal."
          lean := [``TransitionContinuity.signed, ``TransitionContinuity.source,
            ``TransitionContinuity.ifrsTransition, ``TransitionContinuity.continued,
            ``TransitionContinuity.continued_whole, ``TransitionContinuity.transferApplies,
            ``TransitionContinuity.transferred, ``TransitionContinuity.discontinue,
            ``TransitionContinuity.discontinue_completes, ``TransitionContinuity.ceasedAt,
            ``TransitionContinuity.explain],
          uses := ["R249", "R339", "R340"] },
        { id := "R342", kind := .law, title := "Mutual fund corporations: refund interest, section 84, fund switches and start-ups", citation := "ITA 131(3)-(4.1), (8.01), (11)"
          statement := "A capital gains refund may be applied to other liabilities and carries interest from the later of 120 " ++
            "days after the year-end and 30 days after a late return, overpaid interest being clawed back; section 84 " ++
            "deems no dividends from a mutual fund corporation (unless an electing labour-sponsored corporation); a " ++
            "switch between investment-fund classes of a mutual fund corporation gets no 51, 85, 85.1, 86 or 87 " ++
            "rollover unless it is a bona fide whole-class reorganization, a same-class switch within one fund, or a " ++
            "Desjardins same-fund exchange, all backed by the same property; corporations incorporated in 2015 to " ++
            "March 21, 2016 could elect to be mutual fund corporations until 2017; and a prescribed labour-sponsored " ++
            "corporation loses its capital dividend account. Proven: a refund applied and paid adds up to the refund."
          lean := [``FundSwitches.interestStart, ``FundSwitches.interestDays, ``FundSwitches.overpaidInterest,
            ``FundSwitches.applyRefund, ``FundSwitches.applied_whole, ``FundSwitches.section84Applies,
            ``FundSwitches.Exchange, ``FundSwitches.Exchange.rolloverAvailable, ``FundSwitches.switch,
            ``FundSwitches.deemedMutualFund, ``FundSwitches.lsvcc, ``FundSwitches.explain],
          uses := ["R254", "R341"] },
        { id := "R343", kind := .law, title := "Foreign accrual business income of CCPCs", citation := "ITA 93.4"
          statement := "A CCPC or substantive CCPC may elect to treat the part of its controlled foreign affiliates' FAPI that " ++
            "would not be aggregate investment income of a CCPC (and is not derived from deductible related " ++
            "payments), its foreign accrual business income, separately: its 91(4) deduction for that part uses the " ++
            "general relevant tax factor of 4, and the rest its own factor of 1.9; taxable surplus dividends are " ++
            "treated as paid first from FABI surplus pro rata, with 113(1)(b) and (c) at 4 against the underlying " ++
            "FABI surplus tax; elections for years before 2026 may be made by the due date for the first year after " ++
            "2025; and the tax-free surplus balance is computed on the same split. Proven: FABI never exceeds the " ++
            "qualifying income, and the split deduction never exceeds the inclusion."
          lean := [``ForeignAccrualBusinessIncome.Component,
            ``ForeignAccrualBusinessIncome.Component.qualifies, ``ForeignAccrualBusinessIncome.fabi,
            ``ForeignAccrualBusinessIncome.fabi_le, ``ForeignAccrualBusinessIncome.Inclusion,
            ``ForeignAccrualBusinessIncome.fabiDeduction, ``ForeignAccrualBusinessIncome.excessDeduction,
            ``ForeignAccrualBusinessIncome.deduction, ``ForeignAccrualBusinessIncome.deduction_le,
            ``ForeignAccrualBusinessIncome.SurplusDividend,
            ``ForeignAccrualBusinessIncome.fabiSurplusDividend,
            ``ForeignAccrualBusinessIncome.dividendDeduction, ``ForeignAccrualBusinessIncome.timely,
            ``ForeignAccrualBusinessIncome.taxFreeSurplus, ``ForeignAccrualBusinessIncome.explain],
          uses := ["R173", "R342"] },
        { id := "R344", kind := .law, title := "Non-share foreign corporations and specified unit trusts", citation := "ITA 93.2, 93.3"
          statement := "Equity interests in a non-resident corporation without share capital are classes of 100 shares each, " ++
            "held by value, and a contribution of affiliate shares or debt that increases a class's value is an " ++
            "exchange for new shares unless elected out; and an Australian or Indian unit trust in which a Canadian " ++
            "taxpayer's foreign affiliate and its non-arm's length persons hold at least 10% of a class is, for the " ++
            "taxpayer's affiliate results, 233.4 and 212.3, a non-resident corporation with classes of 100 shares, " ++
            "controlled by the Canadian taxpayer with the greatest equity percentage, with 94.2 switched off. Proven: " ++
            "no holder is deemed to own more than the 100 shares of a class."
          lean := [``ForeignEntityShares.deemedShares, ``ForeignEntityShares.classes,
            ``ForeignEntityShares.deemed_le_100, ``ForeignEntityShares.equityInterest,
            ``ForeignEntityShares.newSharesIssued, ``ForeignEntityShares.Trust.specified,
            ``ForeignEntityShares.Situation.applies, ``ForeignEntityShares.controller,
            ``ForeignEntityShares.deemedControlled, ``ForeignEntityShares.section94_2Applies,
            ``ForeignEntityShares.purposes, ``ForeignEntityShares.explain],
          uses := ["R173", "R343"] },
        { id := "R345", kind := .law, title := "Tax on carved-out income", citation := "ITA 209 (Part XII.1)"
          statement := "Resource interests carved out to transfer deductions (capped production payments, interests expected to " ++
            "end or shrink within 10 years or a head lease's remaining term, those others may acquire, or " ++
            "flow-through interests, held to reduce this tax) are carved-out property unless earned by farming in, " ++
            "retained by the farmor, taken on a sale, retained on a disposition or acquired from a non-arm's length " ++
            "person without an avoidance purpose, held by an exempt person or prescribed; their income without " ++
            "section 20, Subdivision E and 104 deductions, less attributable COGPE and oil sands CDE, is taxed at " ++
            "45%, paid in monthly instalments. Proven: the tax never exceeds the carved-out income, and the " ++
            "instalments and balance add up to it."
          lean := [``CarvedOutIncome.Property, ``CarvedOutIncome.Property.horizon,
            ``CarvedOutIncome.Property.shortLived, ``CarvedOutIncome.Exclusion.survives,
            ``CarvedOutIncome.Property.carvedOut, ``CarvedOutIncome.headLease,
            ``CarvedOutIncome.Income.carvedOut, ``CarvedOutIncome.tax, ``CarvedOutIncome.instalments,
            ``CarvedOutIncome.tax_le, ``CarvedOutIncome.instalments_whole, ``CarvedOutIncome.explain],
          uses := ["R169", "R344"] },
        { id := "R346", kind := .law, title := "Taxation years and a ceasing partnership's fiscal period", citation := "ITA 249(1)-(3), 99"
          statement := "A corporation's or resident partnership's taxation year is its fiscal period, a graduated rate estate's " ++
            "its accounting period, and anyone else's the calendar year; a year referred to by a calendar year is " ++
            "each one ending in it; a corporation whose long fiscal period leaves a calendar year without a year-end " ++
            "is deemed to have one on December 31; and a partnership that would cease to exist but for 98(1) ends its " ++
            "fiscal period just before, unless a resident individual member validly elects to keep its normal " ++
            "year-end. Proven: inserting the deemed year-ends keeps every actual one."
          lean := [``TaxationYear.period, ``TaxationYear.referredTo, ``TaxationYear.withDeemedEnds,
            ``TaxationYear.kept, ``TaxationYear.endsOn, ``TaxationYear.Member.validElection,
            ``TaxationYear.memberPeriodEnd, ``TaxationYear.explain],
          uses := ["R215", "R345"] },
        { id := "R347", kind := .law, title := "Surrenders and seizures: definitions, foreign-currency debts and reserves", citation := "ITA 79(1), (5)-(7), 79.1(1), (2.1), (3), (4)"
          statement := "Creditors include mortgagees and conditional sellers, property excludes money and government debt, and a " ++
            "debt's specified amount is its principal and accrued interest; a shareholder or employee benefit for " ++
            "paying a debt counted on a surrender is a repayment of assistance; the creditor's acquisition is no " ++
            "payment by the debtor; foreign-currency debts count at the rate when issued; a debt's specified cost is " ++
            "its adjusted cost base or its cost amount net of the bad-debt part; foreign resource property is not " ++
            "seized from non-residents; and the creditor's reserves for the earlier sale are reduced by the cost " ++
            "adjustments on seizure. Proven: the reduced reserve never exceeds the reserve claimed, and a non-capital " ++
            "debt's specified cost never exceeds its cost amount."
          lean := [``SurrenderDefinitions.isProperty, ``SurrenderDefinitions.specifiedAmount,
            ``SurrenderDefinitions.creditor, ``SurrenderDefinitions.specifiedCost,
            ``SurrenderDefinitions.atIssueRate, ``SurrenderDefinitions.repaymentOfAssistance,
            ``SurrenderDefinitions.paidByAcquisition, ``SurrenderDefinitions.seized,
            ``SurrenderDefinitions.reserveAfterSeizure, ``SurrenderDefinitions.reserve_le,
            ``SurrenderDefinitions.specified_le, ``SurrenderDefinitions.explain],
          uses := ["R187", "R346"] },
        { id := "R348", kind := .law, title := "Non-resident businesses: investment services, resource cessation, actors and agreements", citation := "ITA 115.2, 115(2.1), (2.2), (4)-(6), 115.1"
          statement := "A non-resident fund or investor does not carry on business in Canada merely because a Canadian service " ++
            "provider manages, trades, administers or markets qualified investments for it, if an individual is " ++
            "unaffiliated, a fund has not courted Canadian investors or filed a prospectus and (after a year) is no " ++
            "more than 25% owned by the provider's affiliates, or a partnership is new, mostly unaffiliated or its " ++
            "member unaffiliated; a non-resident actor's Part XIII amounts stay out of taxable income earned in " ++
            "Canada without a 216.1 election, the loan-out corporation's later payment being neither deductible nor " ++
            "taxable; a non-resident leaving its Canadian resource businesses has a year-end and a deemed disposition " ++
            "of its resource property at value; and competent-authority agreements bind."
          lean := [``InvestmentServices.Investment.qualified, ``InvestmentServices.Service.designated,
            ``InvestmentServices.designatedEntity, ``InvestmentServices.safeHarbour,
            ``InvestmentServices.armsLengthFor247, ``InvestmentServices.actorIncluded,
            ``InvestmentServices.actorPayment, ``InvestmentServices.Cessation.applies,
            ``InvestmentServices.Cessation.gains, ``InvestmentServices.Cessation.newCosts,
            ``InvestmentServices.binding, ``InvestmentServices.no_provider,
            ``InvestmentServices.newCosts_length, ``InvestmentServices.explain],
          uses := ["R169", "R347"] },
        { id := "R349", kind := .law, title := "Advertising in foreign newspapers, periodicals and broadcasters", citation := "ITA 19, 19.01, 19.1"
          statement := "An outlay for newspaper advertising directed primarily to a market in Canada is deductible only in a " ++
            "Canadian issue (set, printed, edited and published in Canada, or set or printed partly in the United " ++
            "States) of a Canadian newspaper, one whose publishing right is held by citizens, 3/4-Canadian " ++
            "partnerships, associations or corporations (looking through holding corporations by value and " ++
            "partnerships by their least share of income), not held in trust for others nor controlled in fact by " ++
            "others, with a 12-month grace on ceasing, or in a twice-yearly special Canada edition; periodical " ++
            "advertising directed at Canada is fully deductible at 80% original editorial content and half deductible " ++
            "below; and advertising directed to Canada on a foreign broadcaster is not deductible."
          lean := [``Advertising.throughHolding, ``Advertising.throughPartnership,
            ``Advertising.Capital.qualifies, ``Advertising.Holder.qualifies,
            ``Advertising.Newspaper.qualifiesNow, ``Advertising.Newspaper.canadian,
            ``Advertising.Issue.canadian, ``Advertising.Issue.usExcepted, ``Advertising.newspaperDeductible,
            ``Advertising.periodicalDeductible, ``Advertising.Station.foreign,
            ``Advertising.broadcastDeductible, ``Advertising.newspaper_le, ``Advertising.periodical_half,
            ``Advertising.canadian_issue_excepted, ``Advertising.explain],
          uses := ["R348"] },
        { id := "R350", kind := .law, title := "Expropriation assets received for a business or affiliate taken abroad", citation := "ITA 80.1"
          statement := "Foreign government bonds received for a foreign business or affiliate expropriated may, on election, " ++
            "cost their principal or a lower designated amount, which is also the proceeds for the property but not " ++
            "below its cost amount; on a further election, the foreign tax on each interest receipt is added to the " ++
            "ACB (up to the tax times the ACB over the net interest), interest is deductible up to that addition plus " ++
            "the greater of the ACB and the adjusted principal amount, interest comes before a simultaneous capital " ++
            "receipt, capital received above that greater amount is income, and the added tax is not creditable; " ++
            "bonds received from an affiliate as a dividend or in settlement of its debt cost their principal, the " ++
            "dividend net of 91 and 113 is deductible against the class's ACB, and later losses on the shares or debt " ++
            "are nil."
          lean := [``ExpropriationAssets.Asset.cost, ``ExpropriationAssets.proceeds,
            ``ExpropriationAssets.validDesignations, ``ExpropriationAssets.consolidate,
            ``ExpropriationAssets.taxAddition, ``ExpropriationAssets.interestDeduction,
            ``ExpropriationAssets.Position.afterInterest, ``ExpropriationAssets.capitalIncome,
            ``ExpropriationAssets.Position.afterCapital, ``ExpropriationAssets.Position.receive,
            ``ExpropriationAssets.Position.run, ``ExpropriationAssets.creditableTax,
            ``ExpropriationAssets.affiliateDeduction, ``ExpropriationAssets.perShareReduction,
            ``ExpropriationAssets.nilAfterElection, ``ExpropriationAssets.settlementDividend,
            ``ExpropriationAssets.addition_le_tax, ``ExpropriationAssets.deduction_le,
            ``ExpropriationAssets.cost_le, ``ExpropriationAssets.explain],
          uses := ["R173", "R221", "R349"] },
        { id := "R351", kind := .law, title := "Securities taken for an income debt, grain tickets, and debts moved into or out of a Canadian business", citation := "ITA 76, 76.1"
          statement := "A security or evidence of indebtedness taken in satisfaction of a payable debt that would be income is " ++
            "income at its value when received (or when the debt becomes payable, if received earlier and not payable " ++
            "before then); a cash purchase ticket for Canadian grain delivered to an elevator and payable without " ++
            "interest after the year-end is income in the next year; and a non-resident's foreign-currency debt " ++
            "leaving its Canadian business is deemed settled at its principal then, one entering it being measured " ++
            "from its Canadian dollar amount then."
          lean := [``PaymentInKind.included, ``PaymentInKind.receivedOn, ``PaymentInKind.Grain.listed,
            ``PaymentInKind.Ticket.deferred, ``PaymentInKind.Ticket.yearIncluded, ``PaymentInKind.fx,
            ``PaymentInKind.Debt.leave, ``PaymentInKind.Debt.enter, ``PaymentInKind.Debt.repay,
            ``PaymentInKind.fx_one_sided, ``PaymentInKind.enter_measured, ``PaymentInKind.ticket_next,
            ``PaymentInKind.explain],
          uses := ["R167", "R225", "R350"] },
        { id := "R352", kind := .law, title := "Outlays denied: bribes and non-compliant short-term rentals", citation := "ITA 67.5, 67.7"
          statement := "No deduction is allowed for an outlay made to commit (or conspire to commit) foreign bribery or a listed " ++
            "Criminal Code corruption offence, and any year may be reassessed for it; and the expenses of a " ++
            "residential property rented or offered for under 90 consecutive days are denied in the proportion of its " ++
            "short-term rental days on which the province or municipality prohibited it or it lacked a required " ++
            "registration, licence or permit."
          lean := [``DeniedOutlays.Offence.listed, ``DeniedOutlays.bribeDeductible,
            ``DeniedOutlays.reassessable, ``DeniedOutlays.LocalRule.compliant,
            ``DeniedOutlays.Day.nonCompliant, ``DeniedOutlays.shortTerm, ``DeniedOutlays.shortTermDays,
            ``DeniedOutlays.nonCompliantDays, ``DeniedOutlays.nonCompliantAmount,
            ``DeniedOutlays.rentalDeductible, ``DeniedOutlays.nonCompliant_days_le,
            ``DeniedOutlays.nonCompliant_le, ``DeniedOutlays.compliant_all, ``DeniedOutlays.explain],
          uses := ["R210", "R351"] },
        { id := "R353", kind := .law, title := "Income and loss from a business or property, and a proprietor's fiscal periods", citation := "ITA 9, 11, 13(5.5), (12), (18.1), 18(9.02)"
          statement := "Income from a business or property is its profit for the year and a loss is computed by the same rules, " ++
            "capital gains and losses on disposing of a property being no part of its income or loss; a proprietor's " ++
            "business income for a year is that of the fiscal periods ending in it (plus 34.1 additional income); a " ++
            "20(1)(cc) amount on account of capital cost is capital cost allowance in the later of the year and the " ++
            "year of acquisition; a lease cancellation payment is not for the use of the property; the Class 43.1 " ++
            "Technical Guide is conclusive on engineering matters; and an insurer's acquisition outlay is for " ++
            "services in the year the policy is issued."
          lean := [``BusinessIncome.counted, ``BusinessIncome.profit, ``BusinessIncome.proprietorIncome,
            ``BusinessIncome.forUseOfProperty, ``BusinessIncome.deemedCcaYear, ``BusinessIncome.meetsCriteria,
            ``BusinessIncome.servicesYear, ``BusinessIncome.profit_one_sided, ``BusinessIncome.single_period,
            ``BusinessIncome.deemed_after_acquired, ``BusinessIncome.explain],
          uses := ["R96", "R143", "R352"] },
        { id := "R354", kind := .law, title := "Mandatory disclosure: who files, when, exclusions and voluntary filing; GAAR assessments of others", citation := "ITA 237.3(3)-(17), 237.4(2)-(18), 237.5(2)-(9), 245(5.3)-(8)"
          statement := "A notifiable transaction (or one substantially similar, read broadly) is reported by each person " ++
            "expecting a benefit and one entering into it for them, unless they took prudent care, within 90 days of " ++
            "the earliest of becoming obliged and entering into it, and by each advisor, promoter and related fee " ++
            "earner who knew or should have known, by the earliest of those days, an employer's or partnership's " ++
            "return covering its people and clerical help never obliged; one return covers a series; a reported tax " ++
            "shelter or flow-through share takes a series out of 237.3 unless used to avoid it; voluntary returns " ++
            "filed on time, or up to a year late with a 1-year extension, are deemed filed for 245(5.1); reporting " ++
            "corporations file each uncertain tax treatment by the filing-due date; and anyone may ask within 180 " ++
            "days of another's GAAR reassessment to be assessed on the same transaction."
          lean := [``DisclosureFiling.Person.mustFile, ``DisclosureFiling.earliest,
            ``DisclosureFiling.Dates.first, ``DisclosureFiling.deadlineAB, ``DisclosureFiling.deadlineCD,
            ``DisclosureFiling.substantiallySimilar, ``DisclosureFiling.stillReportable,
            ``DisclosureFiling.covered, ``DisclosureFiling.voluntary, ``DisclosureFiling.uncertainReturns,
            ``DisclosureFiling.requestValid, ``DisclosureFiling.permittedAdjustments,
            ``DisclosureFiling.clerical_never, ``DisclosureFiling.earliest_le,
            ``DisclosureFiling.deadlineCD_none, ``DisclosureFiling.explain],
          uses := ["R177", "R182", "R353"] },
        { id := "R355", kind := .law, title := "Tax shelters: the definition, identification numbers, promoters, investors' claims and penalties", citation := "ITA 237.1"
          statement := "A leveraged gifting arrangement is a tax shelter, and so is a gift-of-property arrangement or a property " ++
            "(not a flow-through share or prescribed property) for which the deductions, losses and other tax amounts " ++
            "represented for the years ending within four years at some year-end equal or exceed its cost less " ++
            "expected prescribed benefits; promoters must obtain an identification number, sell only in its " ++
            "designated year, display it with the legend and file information returns by the end of February (or 30 " ++
            "days after discontinuing); investors claim nothing without the form or while a promoter penalty is " ++
            "unpaid; and early sales or false applications cost the greater of $500 and 25% of the consideration or " ++
            "represented donation value, unreported investors 25%."
          lean := [``TaxShelters.testYears, ``TaxShelters.taxShelter, ``TaxShelters.promoter,
            ``TaxShelters.salePermitted, ``TaxShelters.legends, ``TaxShelters.claimable,
            ``TaxShelters.returnDue, ``TaxShelters.earlySalePenalty, ``TaxShelters.unreportedPenalty,
            ``TaxShelters.limitedRecourse_always, ``TaxShelters.flowThrough_never,
            ``TaxShelters.penalty_floor, ``TaxShelters.due_le, ``TaxShelters.explain],
          uses := ["R260", "R354"] },
        { id := "R356", kind := .law, title := "Partnerships: transfers without election, the bump denial, preserved capital cost, dilutions and Canadian partnerships", citation := "ITA 97(1), (3)-(5), 100(1.3)-(1.5), 102"
          statement := "A member's transfer to a partnership without election is at fair market value; the 97(2) election is " ++
            "denied for bump-ineligible property dropped in after an acquisition of control ahead of an 88(1)(d) " ++
            "partnership bump; depreciable property rolled in below its capital cost keeps that capital cost with the " ++
            "difference deemed claimed; a sale of an interest to a non-resident is excepted from 100(1) where 90% of " ++
            "the property is used in Canadian permanent establishments; a dilution to avoid 100(1) is a deemed gain " ++
            "of the value lost; and a Canadian partnership has only resident members, member partnerships included."
          lean := [``PartnershipTransfers.withoutElection, ``PartnershipTransfers.BumpSeries.blocks,
            ``PartnershipTransfers.Depreciable.ucc, ``PartnershipTransfers.preserved,
            ``PartnershipTransfers.peException, ``PartnershipTransfers.dilutionGain,
            ``PartnershipTransfers.Member.resident, ``PartnershipTransfers.canadianPartnership,
            ``PartnershipTransfers.preserved_ucc, ``PartnershipTransfers.no_dilution_gain,
            ``PartnershipTransfers.explain],
          uses := ["R102", "R103", "R355"] },
        { id := "R357", kind := .law, title := "Non-residents disposing of taxable Canadian property: notices, payments, certificates and excluded property", citation := "ITA 116(1)-(4), (5.02), (5.1), (5.2), (5.4), (6)-(8)"
          statement := "A non-resident disposing of taxable Canadian property that is not excluded (listed shares, debt, fund " ++
            "units, ordinary inventory, regulated insurers' and banks' property, property taxable only by deeming, " ++
            "options and interests in them, and treaty-exempt property unless sold to a related buyer who gave no " ++
            "notice) may notify in advance and, paying 25% of the estimated gain, obtain a certificate limited to the " ++
            "estimate, and must otherwise notify within 10 days of disposing unless the advance notice covered the " ++
            "buyer, proceeds and ACB; gifts and non-arm's length sales use value; (5.2) property follows its own " ++
            "certificate; and certificates for residential property may be refused while Underused Housing Tax " ++
            "obligations are outstanding."
          lean := [``ClearanceCertificates.Property.treatyExempt, ``ClearanceCertificates.Property.excluded,
            ``ClearanceCertificates.Property.inRegime, ``ClearanceCertificates.measure,
            ``ClearanceCertificates.payment, ``ClearanceCertificates.afterNoticeRequired,
            ``ClearanceCertificates.afterNoticeDue, ``ClearanceCertificates.purchaserNoticeTimely,
            ``ClearanceCertificates.certificateIssued, ``ClearanceCertificates.certificateLimit,
            ``ClearanceCertificates.payment_le, ``ClearanceCertificates.excluded_listed,
            ``ClearanceCertificates.explain],
          uses := ["R84", "R356"] },
        { id := "R358", kind := .law, title := "Part XIII withholding: who withholds, exceptions and liability; the rental election's mechanics", citation := "ITA 215, 216(1)-(8)"
          statement := "The payer of an amount subject to Part XIII tax withholds and remits it (a paying agent or a receiving " ++
            "agent instead where one is involved), except an emigrating corporation's deemed dividend to an arm's " ++
            "length non-resident corporation and an individual's residential rent (which the non-resident remits " ++
            "itself), and a payer that fails is liable for the shortfall and may recover it; a 216 return is due " ++
            "within 24 months, or 6 with an undertaking under which the agent remits 25% of the net rent available " ++
            "and tops up to 25% of the gross if the non-resident defaults; the tax withheld over the 216 tax is " ++
            "refunded; and a later disposition producing recapture of CCA claimed under 216 requires a return " ++
            "including it."
          lean := [``PartXIIIRemittance.remitter, ``PartXIIIRemittance.tax,
            ``PartXIIIRemittance.failureLiability, ``PartXIIIRemittance.electionDeadlineMonths,
            ``PartXIIIRemittance.refund, ``PartXIIIRemittance.nr6Remittance,
            ``PartXIIIRemittance.nr6Shortfall, ``PartXIIIRemittance.laterReturnRequired,
            ``PartXIIIRemittance.laterInclusion, ``PartXIIIRemittance.shortfall_tops_up,
            ``PartXIIIRemittance.nr6_le_gross, ``PartXIIIRemittance.explain],
          uses := ["R83", "R357"] },
        { id := "R359", kind := .law, title := "Mutual fund mergers: qualifying exchanges", citation := "ITA 132.2"
          statement := "A mutual fund corporation (not a SIFT wind-up corporation) or trust transferring substantially all its " ++
            "property to mutual fund trusts for units, its shares redeemed for those units within 60 days class by " ++
            "class, on a joint election due six months later, makes a qualifying exchange: each fund's retained " ++
            "property is reset at the lesser of value and the greater of cost amount and a designated amount, with a " ++
            "terminal deduction for excess UCC; transferred property moves at the lesser of value and the greatest of " ++
            "cost amount, agreed amount and non-unit consideration, depreciable property keeping its capital cost; " ++
            "investors roll over at their cost amount, affiliated investors' later losses being denied; the " ++
            "transferee takes a proportionate share of the net refundable capital gains tax on hand; and pre-merger " ++
            "losses expire."
          lean := [``MutualFundMergers.Exchange.qualifying, ``MutualFundMergers.dueMonth,
            ``MutualFundMergers.retainedAmount, ``MutualFundMergers.retainedDepreciable,
            ``MutualFundMergers.classDeduction, ``MutualFundMergers.transferAmount,
            ``MutualFundMergers.transfereeCapital, ``MutualFundMergers.considerationCost,
            ``MutualFundMergers.investorRollover, ``MutualFundMergers.affiliatedProceeds,
            ``MutualFundMergers.rcgtohAddition, ``MutualFundMergers.lossesAfter,
            ``MutualFundMergers.rcgtoh_le, ``MutualFundMergers.transfer_le_value,
            ``MutualFundMergers.affiliated_no_loss, ``MutualFundMergers.explain],
          uses := ["R254", "R342", "R358"] },
        { id := "R360", kind := .law, title := "Mutual fund trusts' December 15 year-end", citation := "ITA 132.11"
          statement := "A mutual fund trust (on the 74th day after the year, not prescribed) may elect a December 15 year-end, " ++
            "reversible with the Minister's concurrence; its share of partnership and trust income for periods ending " ++
            "December 16 to 31 is pulled into the year ending December 15; distributions paid December 16 to 31 are " ++
            "deemed paid on December 15; and an amount it designates and allocates is added to that year's income and " ++
            "deducted the next year up to the allocations, unless part of a series changing its beneficiaries."
          lean := [``FundYearEnd.validElection, ``FundYearEnd.yearEnd, ``FundYearEnd.inWindow,
            ``FundYearEnd.ordinaryYear, ``FundYearEnd.includedYear, ``FundYearEnd.deemedPaidOn,
            ``FundYearEnd.incomeWithDesignation, ``FundYearEnd.followingDeduction, ``FundYearEnd.deduction_le,
            ``FundYearEnd.window_paid_dec15, ``FundYearEnd.included_same_year,
            ``FundYearEnd.reverted_calendar, ``FundYearEnd.explain],
          uses := ["R254", "R359"] },
        { id := "R361", kind := .law, title := "Deposit insurance corporations and their members; demutualized life insurers", citation := "ITA 137.1, 141"
          statement := "A credit union stabilization fund holding at least half its property (by cost) in investment property, " ++
            "its qualifying wholly-owned subsidiaries and the CDIC are deposit insurance corporations: they exclude " ++
            "members' premiums, include debt gains and discount, deduct non-member debt losses, premium, collection, " ++
            "curator and supervision costs and interest on assistance borrowings but not grants or overpayments, are " ++
            "never private corporations or credit unions, and (the CDIC aside) pay (38% less the small business " ++
            "deduction rate) of taxable income; members include assistance kept, payments to their depositors and " ++
            "obligations forgiven, and deduct premiums and repayments not excluded by amendment; resident life " ++
            "insurers and their demutualization holding companies are public corporations, their unlisted shares " ++
            "listed for six months for taxable Canadian property."
          lean := [``DepositInsurers.Corporation.qualifies, ``DepositInsurers.subsidiaryDeemed,
            ``DepositInsurers.Year.income, ``DepositInsurers.tax, ``DepositInsurers.privateCorporation,
            ``DepositInsurers.Member.inclusion, ``DepositInsurers.Member.deduction,
            ``DepositInsurers.publicCorporation, ``DepositInsurers.deemedListed, ``DepositInsurers.tax_sbd_19,
            ``DepositInsurers.cdic_qualifies, ``DepositInsurers.member_amended, ``DepositInsurers.explain],
          uses := ["R136", "R235", "R360"] },
        { id := "R362", kind := .law, title := "Part XII.2: a trust's designated income where it has designated beneficiaries", citation := "ITA 210, 210.2, 210.3"
          statement := "A trust (other than a graduated rate estate, mutual fund trust, exempt, 108(1) excluded or non-resident " ++
            "trust) with a designated beneficiary (a non-resident, an exempt person that bought in, or a trust or " ++
            "partnership tainted by one) that deducts income paid to beneficiaries pays 40% of the least of its " ++
            "designated income (from Canadian real, timber and resource property, Canadian businesses and taxable " ++
            "Canadian property gains, net of their losses), its income, and 100/60 of the deduction; and 2/3 of a " ++
            "designated beneficiary's amateur athlete trust amount; other beneficiaries, and non-residents taxed " ++
            "under Part I, may be credited their proportionate share of the tax, shared through partnerships; the " ++
            "return is due in 90 days; and trustees are liable."
          lean := [``DesignatedBeneficiaries.Beneficiary.designated,
            ``DesignatedBeneficiaries.Beneficiary.designatedFor210_3,
            ``DesignatedBeneficiaries.Source.counted, ``DesignatedBeneficiaries.designatedIncome,
            ``DesignatedBeneficiaries.TrustKind.liable, ``DesignatedBeneficiaries.partXII2Tax,
            ``DesignatedBeneficiaries.amateurTrustTax, ``DesignatedBeneficiaries.credit,
            ``DesignatedBeneficiaries.memberCredit, ``DesignatedBeneficiaries.returnDue,
            ``DesignatedBeneficiaries.credit_le, ``DesignatedBeneficiaries.mft_none,
            ``DesignatedBeneficiaries.residents_none, ``DesignatedBeneficiaries.explain],
          uses := ["R91", "R361"] },
        { id := "R363", kind := .law, title := "Amounts withheld: the deemed trust, receivers, refunds, interest and the $500 threshold", citation := "ITA 227(1)-(7.1), (8.1)-(8.6), (9.1)-(16)"
          statement := "Amounts withheld are held in trust for the Crown and, if unremitted, an equal value of the payer's " ++
            "property is the Crown's with its proceeds paid ahead of secured creditors; receivers, trustees, secured " ++
            "creditors and similar persons causing payments are jointly liable; excess Part XIII tax is refunded on " ++
            "application within two years (less other Crown debts), and tax on a repaid shareholder loan up to the " ++
            "tax on an equal dividend; interest on unwithheld employee amounts runs from the 15th of the next month " ++
            "(to April 30 for residents); payers owe the whole unwithheld tax of non-residents; qualifying " ++
            "non-resident employers escape the penalty after reasonable inquiry; the late-remittance penalty applies " ++
            "only above $500 unless knowing; and each establishment is a separate person for repeated failures."
          lean := [``WithholdingTrust.distribute, ``WithholdingTrust.Role.specified,
            ``WithholdingTrust.jointlyLiable, ``WithholdingTrust.excessRefund, ``WithholdingTrust.loanRefund,
            ``WithholdingTrust.claimAmount, ``WithholdingTrust.interestDays, ``WithholdingTrust.interest,
            ``WithholdingTrust.taxLiability, ``WithholdingTrust.penaltyApplies,
            ``WithholdingTrust.penaltyBase, ``WithholdingTrust.repeatFailure,
            ``WithholdingTrust.dueDespiteAgreement, ``WithholdingTrust.crown_first,
            ``WithholdingTrust.distribute_sums, ``WithholdingTrust.small_remittance,
            ``WithholdingTrust.explain],
          uses := ["R222", "R358", "R362"] },
        { id := "R364", kind := .law, title := "Withholding at source: payments covered, option bonuses, adjustments, overpayments, unknown owners and non-resident employers", citation := "ITA 153"
          statement := "Payers of remuneration, pensions, retiring allowances, fees for services and the other listed amounts " ++
            "withhold and remit the prescribed amount, except actor amounts, certified treaty-resident employers' pay " ++
            "to short-stay treaty-exempt employees and waived fees; stock option benefits are bonuses net of the " ++
            "110(1)(d) deduction and deferred amounts; the Minister may reduce withholding for hardship and payees " ++
            "may elect more; withholding on an error overpayment is undone if elected within three years with the net " ++
            "repaid; and holders of income for unknown owners remit a third of dividends and half of interest and net " ++
            "proceeds within 60 days."
          lean := [``SourceWithholding.Facts.withholds, ``SourceWithholding.optionBonus,
            ``SourceWithholding.withheld, ``SourceWithholding.throughInstitution,
            ``SourceWithholding.overpaymentRepayable, ``SourceWithholding.unknownOwner,
            ``SourceWithholding.qualifyingEmployee, ``SourceWithholding.qualifyingEmployer,
            ``SourceWithholding.withheld_hardship_le, ``SourceWithholding.actor_not_withheld,
            ``SourceWithholding.qualifying_needs_cert, ``SourceWithholding.explain],
          uses := ["R222", "R363"] },
        { id := "R365", kind := .law, title := "Instalments net of refunds and credits, interest relief, carrybacks, penalty interest and corporate interest offset", citation := "ITA 157(2)-(4), 161(4), (4.01), (6)-(11), 161.1"
          statement := "A corporation's monthly (or quarterly) instalments are reduced by a twelfth (or quarter) of its dividend " ++
            "refund and refundable credits; an individual's instalments for interest are the least of the methods; " ++
            "interest stops while tax on blocked foreign income is postponed and starts 90 days after notice of a " ++
            "foreign tax adjustment; interest runs on tax before carrybacks until 30 days after the latest of the " ++
            "later year's end, its return and the request; penalty interest runs from the return's due date, the " ++
            "balance-due day, liability or assessment; and a corporation may offset an accumulated overpayment " ++
            "against an accumulated underpayment, up to the lesser, effective once both accrue, on application within " ++
            "90 days of the latest notice."
          lean := [``InstalmentInterest.monthly, ``InstalmentInterest.quarterly,
            ``InstalmentInterest.leastMethod, ``InstalmentInterest.interestDays,
            ``InstalmentInterest.foreignAdjustmentStart, ``InstalmentInterest.taxForInterest,
            ``InstalmentInterest.carrybackPaidOn, ``InstalmentInterest.penaltyInterestFrom,
            ``InstalmentInterest.Reallocation.valid, ``InstalmentInterest.Reallocation.after,
            ``InstalmentInterest.repayable, ``InstalmentInterest.monthly_le,
            ``InstalmentInterest.least_le_head, ``InstalmentInterest.carryback_after,
            ``InstalmentInterest.explain],
          uses := ["R220", "R364"] },
        { id := "R366", kind := .law, title := "Penalties: repeated failure to report, gross negligence, flow-through renunciations, foreign reporting and trust returns", citation := "ITA 163"
          statement := "A second failure within four years to report $500 or more costs the lesser of 10% of it and half the " ++
            "gross-negligence base net of withholding; a knowing or grossly negligent false statement costs the " ++
            "greater of $100 and half the tax on the understatement (unreported income net of its deductions, and " ++
            "deductions claimed beyond those allowed, carrybacks ignored) plus refundable credits overclaimed; false " ++
            "flow-through renunciations cost 25% of the excess known; false foreign reporting costs $24,000 or 5% of " ++
            "contributions, foreign property cost, or the affiliate's shares and debt (20% of what controlled " ++
            "affiliates hold, trusts as 100-share corporations), or $2,500 or 5% of trust distributions and loans; " ++
            "and a false or missing trust return costs the greater of $2,500 and 5% of its property; the Minister " ++
            "bears the burden of proof."
          lean := [``FalseStatements.Understatement.total, ``FalseStatements.taxAttributable,
            ``FalseStatements.creditsOverclaimed, ``FalseStatements.grossNegligencePenalty,
            ``FalseStatements.repeatedLiable, ``FalseStatements.repeatedPenalty,
            ``FalseStatements.flowThroughPenalty, ``FalseStatements.foreignPenalty,
            ``FalseStatements.trustShares, ``FalseStatements.trustReturnPenalty, ``FalseStatements.gn_floor,
            ``FalseStatements.repeated_le_tenth, ``FalseStatements.foreign_floor, ``FalseStatements.explain],
          uses := ["R246", "R365"] },
        { id := "R367", kind := .law, title := "Penalties: information returns, missing identifiers, SR&ED claim preparers, partnership returns and non-resident corporations", citation := "ITA 162(2.1), (3) to (6), (7.01) to (8.1), (10.4), (11)"
          statement := "A non-resident corporation filing late pays at least the greater of $100 and $25 a day up to 100; each " ++
            "missing item on a prescribed form or identifier not provided on request costs $100 unless excused; a " ++
            "false or missing SR&ED claim preparer disclosure costs $1,000, shared by the claimant and any preparer " ++
            "lacking due diligence; late information returns cost the greater of $100 and $10 to $75 a day (by " ++
            "volume) up to 100 days, and paper returns $125 to $2,500 by volume; a partnership return costs the " ++
            "greater of $100 and $25 a day, and on a repeated failure after a demand $100 a member a month up to 24; " ++
            "tax preparers and corporations not filing electronically pay $25, $100 or $1,000; partnership penalties " ++
            "are assessed as for a corporation; a non-resident trust is a 100-share corporation for 162(10.1); and " ++
            "carrybacks do not reduce the late-filing penalty."
          lean := [``InformationReturnPenalties.nonResidentLate,
            ``InformationReturnPenalties.representativeReturn,
            ``InformationReturnPenalties.ownershipCertificate, ``InformationReturnPenalties.Omission.excused,
            ``InformationReturnPenalties.missingInformation, ``InformationReturnPenalties.Request.excused,
            ``InformationReturnPenalties.missingNumber, ``InformationReturnPenalties.claimPreparer,
            ``InformationReturnPenalties.preparerInformation, ``InformationReturnPenalties.Party.liable,
            ``InformationReturnPenalties.dailyRate, ``InformationReturnPenalties.lateReturns,
            ``InformationReturnPenalties.wrongManner, ``InformationReturnPenalties.partnershipReturn,
            ``InformationReturnPenalties.corporateElectronic, ``InformationReturnPenalties.taxPreparer,
            ``InformationReturnPenalties.underSection160_5, ``InformationReturnPenalties.repeatedPartnership,
            ``InformationReturnPenalties.assessedAsCorporation, ``InformationReturnPenalties.trustShares,
            ``InformationReturnPenalties.shareCost, ``InformationReturnPenalties.penaltyBase,
            ``InformationReturnPenalties.nonResident_ge, ``InformationReturnPenalties.representative_le,
            ``InformationReturnPenalties.wrongManner_small, ``InformationReturnPenalties.charity_exempt,
            ``InformationReturnPenalties.lateReturns_floor, ``InformationReturnPenalties.repeated_le,
            ``InformationReturnPenalties.diligent_preparer, ``InformationReturnPenalties.explain],
          uses := ["R246", "R247", "R366"] },
        { id := "R368", kind := .law, title := "Options: granting, expiry of treasury options, exercise of calls and puts, amended returns and extensions", citation := "ITA 49"
          statement := "Granting an option (other than on a principal residence or a corporation's or trust's own securities to " ++
            "be issued) is a disposition at a nil cost; a treasury option expiring is one too, unless held by and " ++
            "granted to arm's length persons (corporations) or for flow-through expenses; on a call's exercise the " ++
            "premium is added to the vendor's proceeds and the option's cost to the purchaser's cost, and on a put's " ++
            "the option's cost is deducted from the vendor's proceeds and the premium from the grantor's cost; the " ++
            "grantor may amend each earlier grant year to exclude the premium; and extensions are new grants but the " ++
            "same option."
          lean := [``Options.Kind, ``Options.grantGain, ``Options.Holder, ``Options.expiryGain,
            ``Options.callProceeds, ``Options.callCost, ``Options.specifiedAdjustments,
            ``Options.adjustedBase, ``Options.putProceeds, ``Options.putCost, ``Options.initialYearIncome,
            ``Options.Written.total, ``Options.Written.proceeds, ``Options.treasury_no_grant,
            ``Options.armsLength_expiry, ``Options.call_ge, ``Options.put_le, ``Options.initial_le,
            ``Options.adjusted_same, ``Options.explain],
          uses := ["R8", "R312", "R367"] },
        { id := "R369", kind := .law, title := "Country-by-country reporting: multinational groups, who files in Canada, surrogate parents and the due date", citation := "ITA 233.8"
          statement := "A group that consolidates, spans two or more jurisdictions and had at least 750 million euros of revenue " ++
            "last year must file a country-by-country report: its ultimate parent if resident in Canada, otherwise " ++
            "each Canadian constituent entity (or one designated) if the parent's jurisdiction requires no report, " ++
            "has no exchange agreement with Canada, or is in a notified systemic failure, unless a surrogate parent " ++
            "files in a jurisdiction that exchanges with Canada; the report is due 12 months after the year's end or, " ++
            "if later, 30 days after a systemic-failure notice."
          lean := [``CountryByCountry.Group.excluded, ``CountryByCountry.multiJurisdiction,
            ``CountryByCountry.Group.mne, ``CountryByCountry.partnershipResidence,
            ``CountryByCountry.Facts.localTrigger, ``CountryByCountry.Surrogate.relieves,
            ``CountryByCountry.Facts.filer, ``CountryByCountry.twelveMonthsAfter, ``CountryByCountry.dueDate,
            ``CountryByCountry.excluded_not_mne, ``CountryByCountry.domestic_not_mne,
            ``CountryByCountry.parent_files, ``CountryByCountry.due_no_notice, ``CountryByCountry.explain],
          uses := ["R247", "R368"] },
        { id := "R370", kind := .law, title := "Employees profit sharing plans: the plan, the employer's deduction, allocations, receipts, distributions and leaving", citation := "ITA 144"
          statement := "An arrangement requiring profit-based payments to a trustee who allocates all contributions, income, " ++
            "gains and losses each year is an employees profit sharing plan, whose trust pays no tax; the employer " ++
            "deducts payments made in the year or within 120 days after; employees include allocations other than " ++
            "their own payments, capital gains (which are theirs) and Canadian dividends (which may be allocated as " ++
            "deemed taxable dividends), with designated foreign income and tax; receipts are taxed only beyond what " ++
            "is shown to come from amounts already taxed or exempt; property distributed passes at the trust's cost " ++
            "amount, apportioned; and an employee who leaves deducts the contingent allocations taxed but never " ++
            "received."
          lean := [``ProfitSharing.Plan.qualifies, ``ProfitSharing.trustTax,
            ``ProfitSharing.yearEndsOnRegistration, ``ProfitSharing.employerDeduction,
            ``ProfitSharing.Allocation.included, ``ProfitSharing.Allocation.gainsAndLosses,
            ``ProfitSharing.Allocation.deemedDividend, ``ProfitSharing.validFor8,
            ``ProfitSharing.foreignTaxShare, ``ProfitSharing.electedProceeds, ``ProfitSharing.Shown.total,
            ``ProfitSharing.receiptIncluded, ``ProfitSharing.distributedCosts, ``ProfitSharing.trustProceeds,
            ``ProfitSharing.ceasingDeduction, ``ProfitSharing.nonQualifying_taxed, ``ProfitSharing.deemed_le,
            ``ProfitSharing.receipt_le, ``ProfitSharing.ceasing_le, ``ProfitSharing.distributed_length,
            ``ProfitSharing.late_payment, ``ProfitSharing.explain],
          uses := ["R91", "R272", "R369"] },
        { id := "R371", kind := .law, title := "Information returns for transactions with non-arm's length non-residents and transfers to foreign trusts", citation := "ITA 233.1, 233.2"
          statement := "A Canadian resident, a non-resident carrying on business in Canada, or a partnership with a resident " ++
            "member or a Canadian business files a return for each non-arm's length non-resident (or its partnership) " ++
            "with which it had reportable transactions relating to its business (for non-residents, its Canadian " ++
            "business), if those transactions total more than $1,000,000; and a Canadian resident contributor to a " ++
            "non-resident trust (other than an exempt or excluded trust, and unless itself an excluded kind) files a " ++
            "return for the trust's year, non-arm's length transfers to foreign arrangements and entities being " ++
            "treated alike, with an election to rely on another contributor's return."
          lean := [``RelatedNonResidents.Reporter.reporting,
            ``RelatedNonResidents.Reporter.canadianBusinessOnly, ``RelatedNonResidents.Transaction.reportable,
            ``RelatedNonResidents.reportableValue, ``RelatedNonResidents.returnsFor,
            ``RelatedNonResidents.memberOf, ``RelatedNonResidents.ForeignTrust.excluded,
            ``RelatedNonResidents.mustFile, ``RelatedNonResidents.Transfer.reportable,
            ``RelatedNonResidents.electedDue, ``RelatedNonResidents.threshold,
            ``RelatedNonResidents.nonResident_not_reporting, ``RelatedNonResidents.exempt_no_return,
            ``RelatedNonResidents.elected_ge, ``RelatedNonResidents.explain],
          uses := ["R247", "R370"] },
        { id := "R372", kind := .law, title := "A business owner's private health services plan premiums, and an employer's employee benefit plan contributions", citation := "ITA 20.01, 32.1"
          statement := "An individual mainly earning business income deducts private health services plan premiums for their " ++
            "family under a qualifying contract, limited, where at least half of the covered people are arm's length " ++
            "full-time employees, to the cost of equivalent coverage for them, and otherwise to $1,500 a covered " ++
            "adult and $750 a covered minor a year (and to that equivalent cost if there are such employees); and an " ++
            "employer deducts what an employee benefit plan's custodian allocates to it (payments to employees and " ++
            "heirs beyond the plan's income), up to its unrecovered contributions, and the rest once the plan's " ++
            "obligations are met."
          lean := [``PlanDeductions.eligibleIn, ``PlanDeductions.Insurer.qualifies,
            ``PlanDeductions.Employee.equivalentCost, ``PlanDeductions.Period.qualifyingArmsLength,
            ``PlanDeductions.Period.halfTest, ``PlanDeductions.leastEquivalent,
            ``PlanDeductions.Period.formula, ``PlanDeductions.Period.limit, ``PlanDeductions.phspDeduction,
            ``PlanDeductions.custodianAllocation, ``PlanDeductions.planIncome,
            ``PlanDeductions.allocatedDeduction, ``PlanDeductions.terminalDeduction, ``PlanDeductions.phsp_le,
            ``PlanDeductions.allocated_le, ``PlanDeductions.no_completion, ``PlanDeductions.explain],
          uses := ["R353", "R371"] },
        { id := "R373", kind := .law, title := "Segregated funds: the deemed trust, policyholders' interests, transfers, acquisition fees, gains and losses, and cost bases", citation := "ITA 138.1"
          statement := "A life insurer's segregated fund is a trust it administers, whose property and income are not the " ++
            "insurer's; the insurer's seed money and the policyholders' net premiums are interests in it; transfers " ++
            "into and out of the fund are payments and premiums of the insurer and proceeds and cost to the " ++
            "policyholder; the acquisition fee is a capital loss of the trust as interests are disposed of, pro rata; " ++
            "the trust's gains and losses are the policyholders'; the trustee may elect deemed dispositions on " ++
            "withdrawals; property cost bases fall by policyholders' losses on redemptions; and policies in " ++
            "registered plans are excluded."
          lean := [``SegregatedFunds.applies, ``SegregatedFunds.residentFor,
            ``SegregatedFunds.insurerInterestCost, ``SegregatedFunds.acquisitionFee,
            ``SegregatedFunds.policyholderCost, ``SegregatedFunds.transferIn,
            ``SegregatedFunds.transferOutPremium, ``SegregatedFunds.feeLoss, ``SegregatedFunds.feeLosses,
            ``SegregatedFunds.flowThrough, ``SegregatedFunds.electedProceeds,
            ``SegregatedFunds.unallocatedLossSuperficial, ``SegregatedFunds.lossAvailable,
            ``SegregatedFunds.baseAfter, ``SegregatedFunds.registered_excluded, ``SegregatedFunds.feeLoss_le,
            ``SegregatedFunds.baseAfter_le, ``SegregatedFunds.gain_no_loss, ``SegregatedFunds.explain],
          uses := ["R249", "R372"] },
        { id := "R374", kind := .law, title := "Authorized foreign banks: interest on the Canadian branch's liabilities and branch advances", citation := "ITA 20.2"
          statement := "For each calculation period of at most 31 days, an authorized foreign bank deducts, if its liabilities " ++
            "to others and branch advances are at least 95% of its Canadian assets, its interest on those liabilities " ++
            "plus a proportion of the notional interest on its advances (or, if the liabilities alone reach 95%, a " ++
            "proportion of their interest), and otherwise that interest and the notional interest, plus the bank rate " ++
            "on any shortfall it claims up to 95% of its assets; only amounts recorded consistently with the branch " ++
            "financial statements count."
          lean := [``ForeignBankInterest.branchAdvance, ``ForeignBankInterest.validPeriods,
            ``ForeignBankInterest.Period.fullyFunded, ``ForeignBankInterest.Period.liabilitiesSuffice,
            ``ForeignBankInterest.Period.caseAi, ``ForeignBankInterest.Period.caseAii,
            ``ForeignBankInterest.Period.caseB, ``ForeignBankInterest.Period.deduction,
            ``ForeignBankInterest.yearDeduction, ``ForeignBankInterest.counts,
            ``ForeignBankInterest.caseAii_le, ``ForeignBankInterest.caseAi_le, ``ForeignBankInterest.caseB_ge,
            ``ForeignBankInterest.explain],
          uses := ["R313", "R373"] },
        { id := "R375", kind := .law, title := "Taxable capital of financial institutions and insurers, and partnership interests and loans through trusts in the investment allowance", citation := "ITA 181.3, 181.2(5), (6)"
          statement := "A financial institution's capital is its long-term debt, equity and undeducted reserves less deferred " ++
            "tax debits and deficits; a resident insurer's adds 90% of its contractual service margins net of " ++
            "reinsurance (with undeducted reserves for non-life insurers); a non-resident insurer's is its surplus " ++
            "(or attributed surplus), Canadian debt and undeducted reserves; a foreign bank's is 10% of its " ++
            "risk-weighted assets and its capital deductions; less related taxable Canadian financial institutions' " ++
            "shares and debt; and the amount employed in Canada is its tangible Canadian property and partnership " ++
            "share plus its taxable capital apportioned by assets, reserve liabilities or premiums (all of it for a " ++
            "non-resident insurer). For other corporations, partnership interests are carried at a share of the " ++
            "partnership's allowance, and loans through related trusts are looked through."
          lean := [``FinancialInstitutionCapital.General.capital,
            ``FinancialInstitutionCapital.Insurer.lifeCapital,
            ``FinancialInstitutionCapital.Insurer.nonLifeCapital,
            ``FinancialInstitutionCapital.Branch.capital, ``FinancialInstitutionCapital.foreignBankCapital,
            ``FinancialInstitutionCapital.Kind.capital, ``FinancialInstitutionCapital.Investment.eligible,
            ``FinancialInstitutionCapital.investmentAllowance, ``FinancialInstitutionCapital.taxableCapital,
            ``FinancialInstitutionCapital.Proportion.apply, ``FinancialInstitutionCapital.partnershipShare,
            ``FinancialInstitutionCapital.employedInCanada,
            ``FinancialInstitutionCapital.partnershipCarryingValue,
            ``FinancialInstitutionCapital.throughTrust, ``FinancialInstitutionCapital.taxable_le,
            ``FinancialInstitutionCapital.unrelated_ineligible, ``FinancialInstitutionCapital.nonResident_all,
            ``FinancialInstitutionCapital.throughTrust_le, ``FinancialInstitutionCapital.explain],
          uses := ["R197", "R373", "R374"] },
        { id := "R376", kind := .law, title := "Communal organizations: the congregation's deemed trust, the allocation election and gifts", citation := "ITA 143"
          statement := "A congregation whose members live and work together, own nothing and devote their lives to it, and which " ++
            "carries on businesses partly to support them, is taxed as a trust owning its and its wholly owned " ++
            "agencies' property, with no deduction for members' wages; on its election specifying one designated " ++
            "adult per family, its taxable income is allocated 80% by family units (designated members a full share, " ++
            "others half) and 20% equally, less additional allocations, the business part remaining business income; " ++
            "the election binds only if earlier resulting taxes are paid; and its gifts may be passed to the members " ++
            "in proportion."
          lean := [``Congregations.congregation, ``Congregations.businessAgency, ``Congregations.trustDeemed,
            ``Congregations.trustDeductions, ``Congregations.allocation, ``Congregations.allocations,
            ``Congregations.Family.valid, ``Congregations.electionBinds, ``Congregations.businessPart,
            ``Congregations.memberGift, ``Congregations.no_congregation, ``Congregations.salaries_ignored,
            ``Congregations.two_designated, ``Congregations.gift_le, ``Congregations.explain],
          uses := ["R91", "R372", "R375"] },
        { id := "R377", kind := .law, title := "Functional currency: pre-transition debts, instalments, carrybacks, wind-ups and amalgamations, and related-party rules", citation := "ITA 261(10) to (22)"
          statement := "Each payment of a pre-transition or pre-reversion debt recognizes, pro rata, the currency gain or loss " ++
            "frozen at the change of regime; functional currency instalments and balances are converted on their due " ++
            "dates; losses and credits carried back across regimes are converted at the last day of the earlier " ++
            "regime; on a wind-up or amalgamation the subsidiary or predecessor reports in the parent's or new " ++
            "corporation's currency, and predecessors with the same functional currency pass it on; the Minister may " ++
            "direct the currency for related transfers meant to change it; and a fluctuation between related parties' " ++
            "currencies that would reduce income is ignored."
          lean := [``CurrencyTransitions.paymentResult, ``CurrencyTransitions.reversionaryA,
            ``CurrencyTransitions.paymentResults, ``CurrencyTransitions.parkedPayment,
            ``CurrencyTransitions.instalmentsCad, ``CurrencyTransitions.balanceCad,
            ``CurrencyTransitions.deemedTaxPayable, ``CurrencyTransitions.convertBack,
            ``CurrencyTransitions.carriedBack, ``CurrencyTransitions.Combination.reportingAfter,
            ``CurrencyTransitions.Combination.deemedRevocation,
            ``CurrencyTransitions.Combination.instantReversion, ``CurrencyTransitions.amalgamatedCurrency,
            ``CurrencyTransitions.ministerMayDirect, ``CurrencyTransitions.specifiedResult,
            ``CurrencyTransitions.membersParty, ``CurrencyTransitions.full_repayment,
            ``CurrencyTransitions.same_regime, ``CurrencyTransitions.fluctuation_never_hurts,
            ``CurrencyTransitions.windup_adopts, ``CurrencyTransitions.explain],
          uses := ["R223", "R376"] },
        { id := "R378", kind := .law, title := "Reassessment periods: the normal period, extended periods, waivers, carrybacks and consequential reassessments", citation := "ITA 152(3.1) to (6.3)"
          statement := "A year may be reassessed within three years of the original assessment (four for mutual fund trusts and " ++
            "corporations other than CCPCs), and after that only on a listed ground and only as to the matter it " ++
            "concerns: at any time for misrepresentation or under a waiver (until six months after its revocation); " ++
            "three more years for carrybacks, transactions with non-arm's length non-residents and foreign affiliates " ++
            "and other listed matters; six for reduced carried-back losses, ten for 84.1(2.32) transfers; three or " ++
            "four years after late tax shelter, disclosure or EIFEL returns; unreported real property dispositions " ++
            "until three years after they are reported; a year after provincial reallocations; consequential years " ++
            "until a year after appeals end; and carrybacks claimed in time must be reassessed."
          lean := [``Reassessment.addYears, ``Reassessment.addMonths, ``Reassessment.fourYear,
            ``Reassessment.normalEnd, ``Reassessment.Ground.deadline, ``Reassessment.allowed,
            ``Reassessment.consequentialDeadline, ``Reassessment.partIVDeadline,
            ``Reassessment.carrybackRequired, ``Reassessment.within_normal, ``Reassessment.unrelated_barred,
            ``Reassessment.fraud_unlimited, ``Reassessment.explain],
          uses := ["R354", "R377"] },
        { id := "R379", kind := .law, title := "Objections and the restrictions on collection while disputed, with the large-corporation rules", citation := "ITA 165, 225.1"
          statement := "An objection is due 90 days after the assessment (individuals: or a year after their filing-due date); a " ++
            "large corporation's must describe each issue with the relief sought and its reasons (curable within 60 " ++
            "days of a request), and limits its later objections to those issues and that relief; collection waits 90 " ++
            "days after the assessment, and for disputed amounts until 90 days after the objection is decided or the " ++
            "appeal ends, except for withholdings and similar amounts; but a large corporation, with more than $10 " ++
            "million of taxable capital employed in Canada with related corporations, may have half the disputed " ++
            "amount collected."
          lean := [``Objections.objectionDue, ``Objections.objectable, ``Objections.Issue.complies,
            ``Objections.furtherRelief, ``Objections.partnershipObjector, ``Objections.largeCorporation,
            ``Objections.commencement, ``Objections.mayCollect, ``Objections.largeCollectible,
            ``Objections.excluded_always, ``Objections.small_not_large, ``Objections.pending_objection,
            ``Objections.further_le, ``Objections.explain],
          uses := ["R197", "R378"] },
        { id := "R380", kind := .law, title := "Blended payments, deep-discount obligations of exempt, non-resident and government issuers, and indexed debt", citation := "ITA 16"
          statement := "A payment that is partly interest or other income and partly capital is split, the interest being " ++
            "interest on a debt obligation and other income included when received (not for annuities or discount " ++
            "obligations); the discount on an obligation of an exempt, non-resident or government issuer yielding " ++
            "more than 4/3 of its stated rate is income of its first resident, taxable owner holding it as capital " ++
            "property; and the prescribed inflation adjustment on indexed debt is interest received or paid, the " ++
            "holder's being suspended while it is impaired and reserved."
          lean := [``BlendedPayments.Payment.split, ``BlendedPayments.Obligation.deepDiscount,
            ``BlendedPayments.discountIncluded, ``BlendedPayments.indexedInterest,
            ``BlendedPayments.split_total, ``BlendedPayments.market_rate_no_discount,
            ``BlendedPayments.impaired_nothing, ``BlendedPayments.explain],
          uses := ["R305", "R379"] },
        { id := "R381", kind := .law, title := "Dispositions of foreign resource property, through partnerships, and negative resource pool inclusions", citation := "ITA 59(1), (1.1), (3.2), (5), (6)"
          statement := "On disposing of a foreign resource property, the proceeds receivable in the year, less non-deductible " ++
            "disposal costs and the amount designated against the country's pool, are income; a partner's share of a " ++
            "partnership's such proceeds (without designation) are its own proceeds at the fiscal period's end, " ++
            "against which it may designate; and negative exploration, development and foreign resource pools and the " ++
            "66(10.4) and (12.4) amounts are income."
          lean := [``ResourceDisposals.inclusion, ``ResourceDisposals.partnerProceeds,
            ``ResourceDisposals.partnerInclusion, ``ResourceDisposals.Negative.total,
            ``ResourceDisposals.designation_reduces, ``ResourceDisposals.inclusion_le,
            ``ResourceDisposals.explain],
          uses := ["R207", "R169", "R380"] },
        { id := "R382", kind := .law, title := "Mutual fund trusts: status, the capital gains refund, allocations to redeeming unitholders and TCP gains distributions", citation := "ITA 132"
          statement := "A Canadian unit trust investing in property or holding capital real property and meeting the prescribed " ++
            "conditions is a mutual fund trust (not if maintained for non-residents, with exceptions); it accumulates " ++
            "refundable capital gains tax at the highest individual rate on the lesser of its taxable income and " ++
            "taxed capital gains, and is refunded 16.5% of its capital gains redemptions (its redemptions' share of " ++
            "that account grossed up and its unrealized gains, less gains already allocated to redeemers), with " ++
            "interest; it cannot deduct allocations to redeeming unitholders beyond half their gains (for ETFs, " ++
            "beyond its gains pro rated to redemptions); and gains on taxable Canadian property distributed to " ++
            "non-residents are partly taxed under Part XIII."
          lean := [``MutualFundTrusts.Trust.mutualFund, ``MutualFundTrusts.fromStart,
            ``MutualFundTrusts.wholeYear, ``MutualFundTrusts.Year.addition,
            ``MutualFundTrusts.Year.capitalGainsRedemptions, ``MutualFundTrusts.Year.refund,
            ``MutualFundTrusts.run, ``MutualFundTrusts.interestFrom, ``MutualFundTrusts.nonDeductible,
            ``MutualFundTrusts.etfNonDeductible, ``MutualFundTrusts.tcpApplies,
            ``MutualFundTrusts.tcpDistribution, ``MutualFundTrusts.nonResidentSplit,
            ``MutualFundTrusts.refund_le, ``MutualFundTrusts.addition_le, ``MutualFundTrusts.resident_fund,
            ``MutualFundTrusts.nonDeductible_le, ``MutualFundTrusts.explain],
          uses := ["R254", "R91", "R381"] },
        { id := "R383", kind := .law, title := "The Minister's discretions: waiving forms, cancelling penalties and interest, late elections, security and assigned refunds", citation := "ITA 220(2.1) to (4.2), (6), (7)"
          statement := "The Minister may waive prescribed forms (but not late SR&ED or credit forms); within ten calendar years " ++
            "after a year, cancel its penalties and interest, and extend, amend or revoke elections under prescribed " ++
            "provisions, deemed made on time, with every earlier-beginning year reassessed and a penalty of $100 a " ++
            "complete month late up to $8,000; must accept adequate security for amounts in controversy (beyond what " ++
            "a large corporation may have collected) and surrender any excess; and corporations may assign refunds " ++
            "without binding the Crown."
          lean := [``TaxpayerRelief.mayWaiveForm, ``TaxpayerRelief.reliefDeadline,
            ``TaxpayerRelief.afterRelief, ``TaxpayerRelief.lateElectionAvailable,
            ``TaxpayerRelief.completeMonths, ``TaxpayerRelief.lateElectionPenalty,
            ``TaxpayerRelief.yearsReassessed, ``TaxpayerRelief.securityRequired, ``TaxpayerRelief.surrendered,
            ``TaxpayerRelief.crownBound, ``TaxpayerRelief.penalty_le, ``TaxpayerRelief.relief_le,
            ``TaxpayerRelief.security_le, ``TaxpayerRelief.explain],
          uses := ["R379", "R382"] },
        { id := "R384", kind := .law, title := "Life insurance policies: dispositions, proceeds, adjusted cost basis, non-arm's length transfers and rollovers", citation := "ITA 148"
          statement := "A policyholder includes proceeds over adjusted cost basis on disposing of an interest in a life " ++
            "insurance policy (other than under registered plans); policy dividends, policy loans and deaths under " ++
            "non-exempt policies are dispositions; a partial disposition takes A x B/C of the basis; the basis adds " ++
            "premiums, costs, inclusions and limited loan repayments and subtracts proceeds and the net cost of pure " ++
            "insurance; non-arm's length transfers are at the greatest of value, consideration and basis, grinding " ++
            "paid-up capital; and transfers to children and spouses roll over at basis."
          lean := [``LifeInsurancePolicies.Plan.excluded, ``LifeInsurancePolicies.income,
            ``LifeInsurancePolicies.Event.disposition, ``LifeInsurancePolicies.deathDisposition,
            ``LifeInsurancePolicies.dividendProceeds, ``LifeInsurancePolicies.atAccumulatingFund,
            ``LifeInsurancePolicies.Surrender.loanCounted, ``LifeInsurancePolicies.Surrender.proceeds,
            ``LifeInsurancePolicies.Surrender.deemedRepayment, ``LifeInsurancePolicies.loanProceeds,
            ``LifeInsurancePolicies.partBase, ``LifeInsurancePolicies.partCostBasis,
            ``LifeInsurancePolicies.repaymentCounted, ``LifeInsurancePolicies.Basis.amount,
            ``LifeInsurancePolicies.terminatedCoverage, ``LifeInsurancePolicies.transferProceeds,
            ``LifeInsurancePolicies.pucGrind, ``LifeInsurancePolicies.countedContribution,
            ``LifeInsurancePolicies.Transfer.rollover, ``LifeInsurancePolicies.transferAmount,
            ``LifeInsurancePolicies.acquiredOn, ``LifeInsurancePolicies.treatedPost2016,
            ``LifeInsurancePolicies.excluded_no_income, ``LifeInsurancePolicies.part_le,
            ``LifeInsurancePolicies.transfer_ge_value, ``LifeInsurancePolicies.counted_le,
            ``LifeInsurancePolicies.explain],
          uses := ["R373", "R383"] },
        { id := "R385", kind := .law, title := "Annual accrual on non-exempt life insurance policies and annuities", citation := "ITA 12.2(1), (5), (8), (10) to (13)"
          statement := "A holder of a post-1989 interest in a non-exempt life insurance policy (not a prescribed annuity) " ++
            "includes, on each anniversary day, the accumulating fund over the adjusted cost basis, which then rises " ++
            "by the inclusion; an annuity's year-end excess of 148(9) subtractions over additions is included; and " ++
            "post-1989 unfixed premiums and riders on pre-1990 contracts are separate contracts."
          lean := [``PolicyAccrual.Interest.accrues, ``PolicyAccrual.anniversary,
            ``PolicyAccrual.anniversariesIn, ``PolicyAccrual.accrue, ``PolicyAccrual.inclusion,
            ``PolicyAccrual.annuityRecapture, ``PolicyAccrual.separateContractPremium,
            ``PolicyAccrual.riderSeparate, ``PolicyAccrual.exempt_nil, ``PolicyAccrual.accrue_basis,
            ``PolicyAccrual.explain],
          uses := ["R384"] },
        { id := "R386", kind := .law, title := "Refunds: overpayments, repayments pending objection, set-off, refund interest and carrybacks", citation := "ITA 164(1) to (1.7), (2), (2.01), (3) to (5.1), (7)"
          statement := "A corporation's overpayment is its Parts I, I.3, VI and VI.1 payments less what is payable; it is " ++
            "refunded if the return was filed within 3 years (refundable credits before assessment); amounts paid and " ++
            "security beyond the uncontested amount (plus half the contested amount for a large corporation) are " ++
            "repaid once an objection is 120 days old or appealed; refunds are set off against other debts and " ++
            "withheld while returns are outstanding; refund interest runs from the latest of 120 days after the " ++
            "year-end, 30 days after a late return and the overpayment; and carryback overpayments arise 30 days " ++
            "after the later year's return or request."
          lean := [``Refunds.overpayment, ``Refunds.refundable, ``Refunds.beforeAssessment,
            ``Refunds.mustRefund, ``Refunds.Late.allowed, ``Refunds.Pending.eligible,
            ``Refunds.Pending.repayment, ``Refunds.jeopardyApplicationTimely, ``Refunds.excessInstalments,
            ``Refunds.instalmentsCounted, ``Refunds.setOff, ``Refunds.mayRefund,
            ``Refunds.InterestFacts.start, ``Refunds.reliefStart, ``Refunds.carrybackArose,
            ``Refunds.interestDays, ``Refunds.interest, ``Refunds.interestExcess,
            ``Refunds.repayment_le_assessed, ``Refunds.setOff_total, ``Refunds.no_refund_outstanding,
            ``Refunds.explain],
          uses := ["R378", "R379", "R383", "R385"] },
        { id := "R387", kind := .law, title := "Books and records, audits, requirements, foreign-based information and compliance orders", citation := "ITA 230(1), (2.1) to (8), 231.1(1), (3), 231.2, 231.6, 231.7"
          statement := "Businesses keep books and records in Canada for six years after the last year they relate to (or the " ++
            "prescribed period, six years after a late return, through disputes and as demanded, unless the Minister " ++
            "permits disposal); auditors enter dwellings only with consent or a warrant; requirements about unnamed " ++
            "persons need judicial authorization; foreign-based information may be required on at least 90 days' " ++
            "notice, with review suspending the notice and reassessment periods and non-compliance barring the " ++
            "evidence; and compliance orders issue after five clear days."
          lean := [``BooksAndRecords.mustKeep, ``BooksAndRecords.placeOk, ``BooksAndRecords.Retention.until,
            ``BooksAndRecords.Retention.mayDispose, ``BooksAndRecords.readableRequired,
            ``BooksAndRecords.mayEnter, ``BooksAndRecords.warrantAvailable, ``BooksAndRecords.Service.valid,
            ``BooksAndRecords.requirementValid, ``BooksAndRecords.authorizationAvailable,
            ``BooksAndRecords.subject, ``BooksAndRecords.noticeValid, ``BooksAndRecords.reviewTimely,
            ``BooksAndRecords.unreasonable, ``BooksAndRecords.reviewDays, ``BooksAndRecords.extended,
            ``BooksAndRecords.evidenceBarred, ``BooksAndRecords.complianceOrder,
            ``BooksAndRecords.hearingTimely, ``BooksAndRecords.stayed,
            ``BooksAndRecords.dispose_with_permission, ``BooksAndRecords.no_order_if_privileged,
            ``BooksAndRecords.related_nonresident_reasonable, ``BooksAndRecords.setAside_not_barred,
            ``BooksAndRecords.explain],
          uses := ["R378", "R386"] },
        { id := "R388", kind := .law, title := "Collection: the limitation period, garnishment and the super-priority for withholdings", citation := "ITA 222, 224"
          statement := "No action to collect a tax debt may begin after its limitation period, which begins 90 days after the " ++
            "last notice and runs 10 years, restarting on written acknowledgements, payments, actions and derivative " ++
            "assessments and extended by stays, security and non-residence; the Minister may garnish amounts payable " ++
            "within a year, advances within 90 days and periodic payments; withholding debts take money ahead of " ++
            "secured creditors; and a person ignoring a requirement owes the amount required."
          lean := [``Collections.start, ``Collections.Restart.restarts, ``Collections.periodEnd,
            ``Collections.mayCommence, ``Collections.garnishable, ``Collections.advanceGarnishable,
            ``Collections.periodic, ``Collections.superPriority, ``Collections.failureLiability,
            ``Collections.remainingOwed, ``Collections.validService, ``Collections.oral_no_restart,
            ``Collections.superPriority_le, ``Collections.failure_le, ``Collections.explain],
          uses := ["R378", "R379", "R386"] },
        { id := "R389", kind := .law, title := "Third-party civil penalties: planners, valuators and preparers", citation := "ITA 163.2"
          statement := "A person who knowingly or culpably makes a false statement another could use pays the greater of $1,000 " ++
            "and its gross entitlements from the planning or valuation (one penalty per arrangement), or for a " ++
            "statement to or for another, the greater of $1,000 and the lesser of the other's 163(2) penalty and " ++
            "$100,000 plus its gross compensation; good-faith reliance, clerical work and the client's own employees " ++
            "are excluded, and values outside the prescribed range are deemed culpably false."
          lean := [``ThirdPartyPenalties.Conduct.culpable, ``ThirdPartyPenalties.Role.liable,
            ``ThirdPartyPenalties.liable, ``ThirdPartyPenalties.plannerPenalty,
            ``ThirdPartyPenalties.preparerPenalty, ``ThirdPartyPenalties.otherPenalty,
            ``ThirdPartyPenalties.combined, ``ThirdPartyPenalties.laterAssessment,
            ``ThirdPartyPenalties.statementCount, ``ThirdPartyPenalties.valuationDeemedFalse,
            ``ThirdPartyPenalties.planner_floor, ``ThirdPartyPenalties.preparer_floor,
            ``ThirdPartyPenalties.clerical_not_liable, ``ThirdPartyPenalties.explain],
          uses := ["R366", "R388"] },
        { id := "R390", kind := .law, title := "Assessments and determinations: losses, GAAR amounts and partnerships", citation := "ITA 152(1), (1.1) to (3), (3.4), (3.5), (4.4), (7) to (10)"
          statement := "Loss determinations are made only on request and bind both sides; GAAR amounts are determined only while " ++
            "relevant to a year not yet ended; a partnership's income and loss may be determined within 3 years after " ++
            "the later of its information return's due date and filing, binding members who may be reassessed within " ++
            "a year after appeals; liability does not depend on assessment; and an alternative basis may support an " ++
            "assessment after the normal reassessment period unless lost evidence prevents it."
          lean := [``Determinations.lossDetermined, ``Determinations.gaarDetermination,
            ``Determinations.gaarAmountDeterminable, ``Determinations.returnDue,
            ``Determinations.determinationDeadline, ``Determinations.waiverValid,
            ``Determinations.memberDeadline, ``Determinations.nonExistenceDeadline,
            ``Determinations.determinationValid, ``Determinations.liability,
            ``Determinations.alternativeBasis, ``Determinations.assessedForAgreements,
            ``Determinations.request_needed, ``Determinations.liability_fixed, ``Determinations.alt_le,
            ``Determinations.explain],
          uses := ["R378", "R389"] },
        { id := "R391", kind := .law, title := "Stock options: the $200,000 vesting limit, the employer's deduction, cash-outs, exchanges and ordering", citation := "ITA 7(1.11), (1.3) to (7), 110(0.1), (1)(e), (1.1) to (1.9), (2.1)"
          statement := "For employees of non-CCPC employers with over $500 million of revenue, grant-date value vesting in a " ++
            "year beyond $200,000 is non-qualified: the employee loses the half deduction and the notifying employer " ++
            "deducts the benefit; employers may elect to forgo deducting cash-outs so employees keep the deduction; " ++
            "repricings and splits adjust the price test; option and share exchanges that do not increase value are " ++
            "continuations; and identical securities are disposed of ordinary shares first, then option lots by " ++
            "agreement, with a 30-day identification."
          lean := [``OptionRules.specifiedPerson, ``OptionRules.proRataVestingYear,
            ``OptionRules.nonQualifiedValue, ``OptionRules.nonQualifiedCount, ``OptionRules.split,
            ``OptionRules.limitApplies, ``OptionRules.notified, ``OptionRules.EmployerClaim.deduction,
            ``OptionRules.employeeDeduction, ``OptionRules.exerciseOrder, ``OptionRules.cashOutDeduction,
            ``OptionRules.cashOutEmployeeDeduction, ``OptionRules.adjustedGrantValue,
            ``OptionRules.repricedAsNewGrant, ``OptionRules.donatedDeduction,
            ``OptionRules.optionExchangeRollover, ``OptionRules.shareExchangeRollover,
            ``OptionRules.mftNonArmsLength, ``OptionRules.dispositionOrder, ``OptionRules.identified,
            ``OptionRules.cancellationBenefit, ``OptionRules.section7Applies, ``OptionRules.employerIncome,
            ``OptionRules.nonQualified_le, ``OptionRules.under_limit, ``OptionRules.employer_only_nq,
            ``OptionRules.explain],
          uses := ["R68", "R369", "R390"] },
        { id := "R392", kind := .law, title := "International shipping: foreign-incorporated shipping corporations, holding entities and the exemptions", citation := "ITA 250(6) to (6.05), 81(1)(c) to (c.4), 248(1) international shipping"
          statement := "A foreign-formed corporation whose principal business is international shipping, or that holds eligible " ++
            "interests (25% of votes and value) in eligible entities making up half its property, with substantially " ++
            "all its revenue from shipping and those interests, not continued into Canada and electing, is resident " ++
            "only in its home country; service entities owned by eligible entities are treated as shipping; " ++
            "non-residents' shipping income is exempt on reciprocity, and qualifying Canadian corporations' shipping " ++
            "income, vessel gains and recapture are exempt."
          lean := [``InternationalShipping.Activity.shipping, ``InternationalShipping.internationalTraffic,
            ``InternationalShipping.eligibleInterest, ``InternationalShipping.Corporation.businessTest,
            ``InternationalShipping.Corporation.revenueTest,
            ``InternationalShipping.Corporation.deemedNonResident,
            ``InternationalShipping.Corporation.eligibleEntity,
            ``InternationalShipping.ServiceEntity.deemedShipping, ``InternationalShipping.nonResidentExempt,
            ``InternationalShipping.residentExempt, ``InternationalShipping.vesselGainExempt,
            ``InternationalShipping.recaptureExempt, ``InternationalShipping.no_election,
            ``InternationalShipping.vessel_le, ``InternationalShipping.explain],
          uses := ["R248", "R391"] },
        { id := "R393", kind := .law, title := "Instalments by individuals: sole proprietors, farmers and fishers", citation := "ITA 155, 156, 156.1"
          statement := "An individual whose net tax owing exceeds $3,000 ($1,800 in Quebec) this year and in either of the two " ++
            "preceding years pays quarterly a quarter of the estimate or prior base, or the no-calculation amounts " ++
            "from the two preceding bases; a farmer or fisher (exempt if any of the three years is within the " ++
            "threshold) pays two-thirds by December 31; nothing falls due after death; and the balance is due on the " ++
            "balance-due day."
          lean := [``IndividualInstalments.threshold, ``IndividualInstalments.Taxes.netTaxOwing,
            ``IndividualInstalments.required, ``IndividualInstalments.quarterDays,
            ``IndividualInstalments.Method.payments, ``IndividualInstalments.mftPayments,
            ``IndividualInstalments.farmerPayment, ``IndividualInstalments.leastTotal,
            ``IndividualInstalments.dueBeforeDeath, ``IndividualInstalments.balance,
            ``IndividualInstalments.gre_exempt, ``IndividualInstalments.estimate_four,
            ``IndividualInstalments.explain],
          uses := ["R365", "R392"] },
        { id := "R394", kind := .law, title := "Film credits: what labour counts, co-producers, tax shelters, revoked certificates and no doubling", citation := "ITA 125.4(1.1), (2), (4), (6), (7), 125.5(2), (4) to (6)"
          statement := "Labour expenditure for the film credits excludes profit- or revenue-based pay, (for the Canadian credit) " ++
            "non-resident non-citizens' services, post-production work outside the listed duties, SR&ED amounts, " ++
            "payments to a co-producer and (for the services credit) marketing and other productions' costs; tax " ++
            "shelter productions get no credit; revoked certificates are deemed never issued, episode by episode; " ++
            "productions with 2020 or 2021 labour get a third year to begin; and the services credit is unavailable " ++
            "where the Canadian credit is claimed."
          lean := [``FilmCreditRules.Duty.listed, ``FilmCreditRules.Payment.countsCanadian,
            ``FilmCreditRules.Payment.countsServices, ``FilmCreditRules.labourCanadian,
            ``FilmCreditRules.labourServices, ``FilmCreditRules.coProducerCost,
            ``FilmCreditRules.commencementYears, ``FilmCreditRules.creditAllowed,
            ``FilmCreditRules.seriesCost, ``FilmCreditRules.certified,
            ``FilmCreditRules.servicesCreditAllowed, ``FilmCreditRules.credit,
            ``FilmCreditRules.profit_based_excluded, ``FilmCreditRules.shelter_nil,
            ``FilmCreditRules.explain],
          uses := ["R199", "R393"] },
        { id := "R395", kind := .law, title := "Collection measures: certificates and memorials, seizure and sale, jeopardy orders and departing taxpayers", citation := "ITA 223, 225, 225.2, 226"
          statement := "Unpaid tax, CPP, EI and agreeing-province amounts may be certified as Federal Court judgments with " ++
            "interest and costs, and memorials charge the debtor's property behind earlier perfected interests " ++
            "(secured in bankruptcy); goods may be seized after 30 days' notice and auctioned after 10 days, the " ++
            "surplus returned; a judge must authorize immediate collection on reasonable grounds of jeopardy, served " ++
            "within 72 hours and reviewable within 30 days without appeal; and a departing taxpayer's taxes are " ++
            "payable at once."
          lean := [``CollectionMeasures.Source.certifiable, ``CollectionMeasures.judgmentAmount,
            ``CollectionMeasures.ranksBehind, ``CollectionMeasures.memorialRecovery,
            ``CollectionMeasures.saleAllowed, ``CollectionMeasures.seizureAllowed,
            ``CollectionMeasures.auctionAllowed, ``CollectionMeasures.surplus, ``CollectionMeasures.seizable,
            ``CollectionMeasures.authorized, ``CollectionMeasures.servedInTime,
            ``CollectionMeasures.reviewTimely, ``CollectionMeasures.appealable,
            ``CollectionMeasures.demandable, ``CollectionMeasures.surplus_le,
            ``CollectionMeasures.recovery_le, ``CollectionMeasures.no_appeal, ``CollectionMeasures.explain],
          uses := ["R379", "R388", "R394"] },
        { id := "R396", kind := .law, title := "Segregated fund mergers", citation := "ITA 138.2"
          statement := "When all of one related segregated fund's property moves to another, its beneficiaries receive only " ++
            "interests in the other, the trustee is resident and elects within six months, the funds' years end, " ++
            "earlier losses lapse, beneficiaries roll over at cost amount, each fund property is disposed of at the " ++
            "lesser of value and the greater of cost amount and the amount designated, and net losses on the transfer " ++
            "do not flow out to policyholders."
          lean := [``SegregatedFundMergers.Transfer.due, ``SegregatedFundMergers.Transfer.qualifying,
            ``SegregatedFundMergers.transferAmount, ``SegregatedFundMergers.result,
            ``SegregatedFundMergers.lossesFlowingOut, ``SegregatedFundMergers.beneficiaryRollover,
            ``SegregatedFundMergers.lossesCarriedOver, ``SegregatedFundMergers.transfer_le_value,
            ``SegregatedFundMergers.flow_le_gains, ``SegregatedFundMergers.explain],
          uses := ["R373", "R395"] },
        { id := "R397", kind := .law, title := "Corporate migration on amalgamation, and the emigration tax's paid-up capital restoration for foreign affiliate dumping", citation := "ITA 128.2, 219.1(3) to (5)"
          statement := "A non-resident predecessor amalgamating into a Canadian corporation becomes resident just before, and a " ++
            "resident one merging into a foreign corporation ceases to be, but not on purchases or wind-ups; and an " ++
            "emigrating corporation whose paid-up capital was ground under 212.3 for a CRIC's investment has it " ++
            "restored, for the emigration tax, by the lesser of the grind and its subject corporation holdings."
          lean := [``CorporateMigration.Reorg.covered, ``CorporateMigration.change,
            ``CorporateMigration.Restoration.applies, ``CorporateMigration.Restoration.increase,
            ``CorporateMigration.taxWithRestoration, ``CorporateMigration.purchase_no_change,
            ``CorporateMigration.increase_le, ``CorporateMigration.explain],
          uses := ["R216", "R396"] },
        { id := "R398", kind := .law, title := "The capital gains exemption: the overall cap, residence, non-resident periods, reserves and NISA accounts", citation := "ITA 110.6(1.1), (4), (5), (13), (31)"
          statement := "NISA accounts count as nil in the share asset tests; the year's deduction is capped at the (2)(a) and " ++
            "(2.2) amounts; an individual resident during the year and throughout the year before or after is " ++
            "resident throughout; non-resident periods' gains are nil; and a reserve inclusion from qualifying " ++
            "property reduces the deduction by the excess claimed through reserves over full claims each year."
          lean := [``ExemptionLimits.assetsForTests, ``ExemptionLimits.totalDeduction,
            ``ExemptionLimits.residentThroughout, ``ExemptionLimits.gainsCounted,
            ``ExemptionLimits.afterReserveRule, ``ExemptionLimits.total_le, ``ExemptionLimits.reserve_le,
            ``ExemptionLimits.explain],
          uses := ["R19", "R397"] },
        { id := "R399", kind := .law, title := "GST/HST and QST input tax credits as government assistance", citation := "ITA 248(15) to (18.1)"
          statement := "An input tax credit is government assistance received when the tax was paid or payable if claimed in " ++
            "that period or (for registrants over $500,000) at least 120 days before the normal reassessment period " ++
            "ends, else at the end of the claim's period (small registrants) or of the first later year whose " ++
            "reassessment period ends at least 120 days after the claim; vehicle and aircraft credits at the next " ++
            "year's start; recaptured credits are assistance repaid; and GST on a change of use is acquisition cost."
          lean := [``SalesTaxCredits.Claim.particular, ``SalesTaxCredits.Claim.receivedOn,
            ``SalesTaxCredits.rebateReceivedOn, ``SalesTaxCredits.vehicleReceivedOn,
            ``SalesTaxCredits.deemedClaimPeriod, ``SalesTaxCredits.netCost,
            ``SalesTaxCredits.costAfterChangeOfUse, ``SalesTaxCredits.rebate_same,
            ``SalesTaxCredits.netCost_le, ``SalesTaxCredits.explain],
          uses := ["R378", "R398"] },
        { id := "R400", kind := .law, title := "General rules: available for use, partitions, accounting methods, debts, no double counting, limited-recourse gift repayments, synthetic equity and the substantive CCPC anti-avoidance rule", citation := "ITA 248(19) to (21), (24), (26) to (28), (34), (42), (43)"
          statement := "A partition of co-owned property is a disposition and acquisition only to the extent a co-owner's value " ++
            "changes, and a continuation if every share is unchanged; equity and consolidation accounting are not " ++
            "used; liabilities for borrowing, property, services or deductible amounts are obligations at their " ++
            "amount; nothing counts twice; repaying limited-recourse gift debt is a further gift; and a non-CCPC " ++
            "structured to avoid the 123.3 tax is a substantive CCPC until it becomes a CCPC, has a loss restriction " ++
            "event or emigrates."
          lean := [``GeneralRules.CoOwner.keptBp, ``GeneralRules.CoOwner.costDisposed,
            ``GeneralRules.CoOwner.proceedsDisposed, ``GeneralRules.CoOwner.acquired,
            ``GeneralRules.continuation, ``GeneralRules.obligationPrincipal, ``GeneralRules.partOf,
            ``GeneralRules.notTwice, ``GeneralRules.deemedGift, ``GeneralRules.arrangements,
            ``GeneralRules.deemedSubstantive, ``GeneralRules.methodAllowed, ``GeneralRules.kept_le,
            ``GeneralRules.notTwice_le, ``GeneralRules.explain],
          uses := ["R195", "R399"] },
        { id := "R401", kind := .law, title := "Substituted property, series of transactions, identical debt obligations and beneficial interests in trusts", citation := "ITA 248(5), (10), (12), (25)"
          statement := "Property acquired through any chain of substitutions, and a stock dividend share, is substituted for the " ++
            "original; a series includes related transactions completed in contemplation of it; two obligations of a " ++
            "debtor are identical if all rights but principal match; and a person is beneficially interested in a " ++
            "trust if it has any right as a beneficiary, is a member of an interested partnership, or might become " ++
            "one through a discretion where the trust got property or assistance from it or a related person."
          lean := [``SubstitutionAndSeries.Substitution, ``SubstitutionAndSeries.reach,
            ``SubstitutionAndSeries.substituted, ``SubstitutionAndSeries.series,
            ``SubstitutionAndSeries.identical, ``SubstitutionAndSeries.Link.tainted,
            ``SubstitutionAndSeries.Interest.deemed, ``SubstitutionAndSeries.Interest.interested,
            ``SubstitutionAndSeries.substituted_self, ``SubstitutionAndSeries.series_length_le,
            ``SubstitutionAndSeries.identical_principal, ``SubstitutionAndSeries.right_interested,
            ``SubstitutionAndSeries.explain],
          uses := ["R23", "R88", "R177", "R400"] },
        { id := "R402", kind := .law, title := "Offences: evasion, false refund claims, failure to file or comply, shelter numbers, confidentiality and designated numbers", citation := "ITA 237(1.1) to (3), 238, 239"
          statement := "Evasion and false refund claims carry fines of 50% to 200% of the tax or excess refund and up to 2 years " ++
            "on summary conviction, or 100% to 200% and up to 5 years on indictment; failure to file or comply, " ++
            "$1,000 to $25,000 and up to 12 months; a wrong shelter number, 100% to 200% of the investor's cost; " ++
            "misusing numbers or information, up to $5,000; a conviction displaces a civil penalty not assessed " ++
            "before the information was laid; and every filer gives its designated number."
          lean := [``Offences.designatedNumber, ``Offences.mayCommunicate, ``Offences.Offence.base,
            ``Offences.sentence, ``Offences.civilPenaltyStands, ``Offences.appealStayed,
            ``Offences.fine_range, ``Offences.penalty_without_conviction, ``Offences.explain],
          uses := ["R366", "R367", "R401"] },
        { id := "R403", kind := .law, title := "Procedure and evidence: prosecutions, the limitation period, when notices are sent and received, and partnerships", citation := "ITA 244(1) to (6.1), (14) to (15), (20) to (22)"
          statement := "An information may be laid by an authorized person within 8 years after the matter arose, where the " ++
            "accused resides or carries on business; a notice of assessment is presumed sent on its date and the " ++
            "assessment made then; a business-number notice posted online is sent and received when posted unless " ++
            "mail was requested 30 days before; and a notice to a partnership's address, or a general partner, " ++
            "reaches every member."
          lean := [``Procedure.mayLay, ``Procedure.jurisdiction, ``Procedure.limitationEnds,
            ``Procedure.timely, ``Procedure.presumedSent, ``Procedure.assessedOn,
            ``Procedure.givenToAllMembers, ``Procedure.mail_presumed, ``Procedure.limited_partner_not,
            ``Procedure.explain],
          uses := ["R390", "R402"] },
        { id := "R404", kind := .law, title := "Return of fuel charge proceeds to farmers, and the small business carbon rebate's remaining rules", citation := "ITA 127.42, 127.421(6) to (11)"
          statement := "A farmer with $25,000 or more of farming deductions is deemed to have paid, for each designated province " ++
            "and calendar year, the payment rate times its eligible farming expenses allocated to the province, " ++
            "prorated by the days of its year in the calendar year; partners get their (tiered) specified proportion " ++
            "of the partnership's amount; and the small business carbon rebate is not income, ignores employees of a " ++
            "corporation amalgamated that year, places each employee in one province and uses the first year ending " ++
            "in a calendar year."
          lean := [``FarmFuelCharge.relevantProportion, ``FarmFuelCharge.eligibleExpenses,
            ``FarmFuelCharge.Province.rate, ``FarmFuelCharge.daysIn, ``FarmFuelCharge.days,
            ``FarmFuelCharge.Province.amount, ``FarmFuelCharge.deemedPaid, ``FarmFuelCharge.tieredProportion,
            ``FarmFuelCharge.memberPaid, ``FarmFuelCharge.assistance, ``FarmFuelCharge.rebateIncluded,
            ``FarmFuelCharge.continuesPredecessor, ``FarmFuelCharge.employeesCounted,
            ``FarmFuelCharge.provinceOf, ``FarmFuelCharge.particularYear, ``FarmFuelCharge.small_farm,
            ``FarmFuelCharge.not_filed, ``FarmFuelCharge.amalgamated_nil, ``FarmFuelCharge.explain],
          uses := ["R145", "R239", "R403"] },
        { id := "R405", kind := .law, title := "The air quality improvement tax credit", citation := "ITA 127.43"
          statement := "A qualifying corporation (a CCPC with under $15,000,000 of group taxable capital), an individual or a " ++
            "partnership is deemed to have paid 25% of its total ventilation expense: the lesser of its per-location " ++
            "expenses (each capped at $10,000 less prior and affiliates' claims, after unrepaid assistance) and " ++
            "$50,000 times its share (100%, or a filed agreement's percentage if affiliates also claim) less prior " ++
            "claims; partners get their (tiered) specified proportion of 25% of the partnership's."
          lean := [``AirQualityCredit.qualifyingCorporation, ``AirQualityCredit.Entity.eligible,
            ``AirQualityCredit.inPeriod, ``AirQualityCredit.qualifyingLocation,
            ``AirQualityCredit.Location.expense, ``AirQualityCredit.share,
            ``AirQualityCredit.totalVentilation, ``AirQualityCredit.deemedPaid, ``AirQualityCredit.memberPaid,
            ``AirQualityCredit.tieredProportion, ``AirQualityCredit.affiliated,
            ``AirQualityCredit.location_le, ``AirQualityCredit.total_le, ``AirQualityCredit.credit_le,
            ``AirQualityCredit.explain],
          uses := ["R136", "R404"] },
        { id := "R406", kind := .law, title := "Shareholders' liability for Part III and III.1 tax, and returns under Parts III to VI.1", citation := "ITA 183.2, 185, 185.2, 187, 191.4"
          statement := "A shareholder receiving an excessive capital dividend, or (from a CCPC, not at arm's length) an " ++
            "excessive eligible dividend, is jointly liable for the corporation's Part III or III.1 tax in proportion " ++
            "to its dividend; the corporation's payments discharge it only by (A − B) × C ÷ D once its other " ++
            "liabilities are covered; and Part III.1, IV, IV.1 and VI.1 returns are due with the Part I return, with " ++
            "interest on late Part III and IV tax."
          lean := [``ShareholderLiability.shareOfTax, ``ShareholderLiability.Kind.liable,
            ``ShareholderLiability.liability, ``ShareholderLiability.dischargedByCorporation,
            ``ShareholderLiability.remaining, ``ShareholderLiability.Part.returnRequired,
            ``ShareholderLiability.returnDue, ``ShareholderLiability.interestDays,
            ``ShareholderLiability.mayAssessShareholder, ``ShareholderLiability.share_le,
            ``ShareholderLiability.arms_length_not_liable, ``ShareholderLiability.remaining_le,
            ``ShareholderLiability.explain],
          uses := ["R112", "R47", "R156", "R157", "R405"] },
        { id := "R407", kind := .law, title := "Exempt entities: public-sector corporations, business and non-profit organizations, and research corporations", citation := "ITA 149(1)(c) to (e), (i) to (n), (1.1) to (4), (8), (9), (11)"
          statement := "A corporation wholly or 90% owned by the Crown, by Crown corporations, or (with no more than 10% of its " ++
            "income from outside their boundaries, ignoring government agreements and regulated utilities) by " ++
            "municipalities is exempt, unless others hold more than 10% of the votes, control it, or have rights that " ++
            "would take it out; so are boards of trade, non-profit clubs and associations operated exclusively other " ++
            "than for profit, labour and fraternal societies (but not their life insurance income), and research " ++
            "corporations that carry on no business and spend 90% of their gross revenue on SR&ED."
          lean := [``ExemptEntities.held, ``ExemptEntities.PublicCorp.outsideIncome,
            ``ExemptEntities.PublicCorp.local, ``ExemptEntities.paragraphs,
            ``ExemptEntities.PublicCorp.exemptUnder, ``ExemptEntities.incomeForTests,
            ``ExemptEntities.researchGross, ``ExemptEntities.acquiredControl,
            ``ExemptEntities.Organization.exempt, ``ExemptEntities.fraternalTaxable,
            ``ExemptEntities.private_votes_block, ``ExemptEntities.profit_club, ``ExemptEntities.gross_le,
            ``ExemptEntities.explain],
          uses := ["R4", "R233", "R406"] },
        { id := "R408", kind := .law, title := "Becoming or ceasing to be exempt, recreational clubs, part-year income, and exempt organizations' returns", citation := "ITA 149(5) to (7.1), (10), (12)"
          statement := "A dining, recreational or sporting club is a deemed trust taxed on its property income and gains on " ++
            "non-facility property less $2,000; a corporation becoming or ceasing to be exempt has a year-end, claims " ++
            "its maximum reserves, disposes of and reacquires everything at fair market value, and starts afresh for " ++
            "losses and credits; a research corporation's late form costs the greater of $500 and 2% of taxable " ++
            "income per month (up to 12); and non-profits with over $10,000 of investment income or $200,000 of " ++
            "assets file an information return within 6 months."
          lean := [``ExemptStatus.Club.taxable, ``ExemptStatus.periodTaxable, ``ExemptStatus.monthsLate,
            ``ExemptStatus.formPenalty, ``ExemptStatus.Change.gains, ``ExemptStatus.Change.losses,
            ``ExemptStatus.Change.newCosts, ``ExemptStatus.Change.carried, ``ExemptStatus.yearEnd,
            ``ExemptStatus.infoReturnRequired, ``ExemptStatus.infoReturnDue, ``ExemptStatus.penalty_cap,
            ``ExemptStatus.nothing_carried, ``ExemptStatus.newCosts_length, ``ExemptStatus.explain],
          uses := ["R407"] },
        { id := "R409", kind := .law, title := "Extensions of time to object and appeal, and appeals to the Tax Court", citation := "ITA 166.1, 166.2, 167, 169(1), (2) to (4)"
          statement := "A late objection may be allowed by the Minister (or, after a refusal or 90 days' silence, the Tax Court) " ++
            "if applied for within a year, the taxpayer was unable to act or intended to object, it is just and " ++
            "equitable and it applied as soon as it could; an appeal lies 90 days after objecting without a decision " ++
            "or within 90 days after one, extendable within a year with reasonable grounds; and limited " ++
            "reassessments, a large corporation's undescribed issues and waived issues cannot be appealed beyond " ++
            "those limits."
          lean := [``Appeals.lastApplicationDay, ``Appeals.withinYear, ``Appeals.objectionExtension,
            ``Appeals.servedOn, ``Appeals.mayApplyToCourt, ``Appeals.appealExtension, ``Appeals.appealDue,
            ``Appeals.mayAppeal, ``Appeals.issueAppealable, ``Appeals.largeRelief,
            ``Appeals.consentReassessment, ``Appeals.relief_le, ``Appeals.waived_never, ``Appeals.no_grounds,
            ``Appeals.explain],
          uses := ["R379", "R403", "R408"] },
        { id := "R410", kind := .law, title := "Returns of income: who files, the filing-due dates, and bare trusts", citation := "ITA 150(1) to (3), (5)"
          statement := "A corporation resident, carrying on business, with a taxable gain or taxable Canadian property " ++
            "disposition, or owing tax files within six months after its year-end; a trust within 90 days; an " ++
            "individual by April 30, or June 15 if it or its spouse carried on business, later if it or its spouse " ++
            "died after October; resident express trusts file unless an exception applies; and a bare trust is a " ++
            "trust for filing unless one of the (1.31) exceptions applies."
          lean := [``ReturnFiling.excludedDisposition, ``ReturnFiling.Corporation.mustFile,
            ``ReturnFiling.individualMustFile, ``ReturnFiling.livingDue, ``ReturnFiling.afterDeath,
            ``ReturnFiling.dueDate, ``ReturnFiling.valueExceptions, ``ReturnFiling.trustMustFile,
            ``ReturnFiling.bareTrustFiles, ``ReturnFiling.representativeFiles, ``ReturnFiling.charity_not,
            ``ReturnFiling.exception_no_bare, ``ReturnFiling.corporation_six_months, ``ReturnFiling.explain],
          uses := ["R84", "R378", "R409"] },
        { id := "R411", kind := .law, title := "Transfers by a corporation denied the 61.3 deduction, and excess refunds", citation := "ITA 160.4, 160.1(1), (3), (4)"
          statement := "A non-arm's length transferee of property from a corporation that thereby loses its 61.3 deduction is " ++
            "jointly liable for the lesser of the corporation's tax for the year and the shortfall in consideration, " ++
            "as is an onward transferee meant to defeat collection; the corporation's payments discharge the " ++
            "transferee only below the joint amount; and an excess refund is payable from the day refunded, with " ++
            "interest unless it came from a benefit or the carbon rebate."
          lean := [``RefundsAndTransfers.Transfer.shortfall, ``RefundsAndTransfers.firstLiability,
            ``RefundsAndTransfers.onwardLiability, ``RefundsAndTransfers.remainingJoint,
            ``RefundsAndTransfers.Excess.payableFrom, ``RefundsAndTransfers.Excess.bearsInterest,
            ``RefundsAndTransfers.Excess.interestDays, ``RefundsAndTransfers.first_le_tax,
            ``RefundsAndTransfers.first_le_shortfall, ``RefundsAndTransfers.remaining_le,
            ``RefundsAndTransfers.rebate_no_interest, ``RefundsAndTransfers.explain],
          uses := ["R138", "R239", "R410"] },
        { id := "R412", kind := .law, title := "Electronic filing and payment", citation := "ITA 150.1, 160.5"
          statement := "A prescribed corporation must file electronically ($1,000 otherwise); a tax preparer (paid for more than " ++
            "five returns of a kind) must file all but five of each kind electronically ($25 per individual and $100 " ++
            "per corporate paper return otherwise); an electronic return is filed when acceptance is acknowledged; " ++
            "and payments over $10,000 must be made electronically unless that cannot reasonably be done."
          lean := [``ElectronicFiling.taxPreparer, ``ElectronicFiling.paperFailures,
            ``ElectronicFiling.preparerPenalty, ``ElectronicFiling.corporationPenalty,
            ``ElectronicFiling.filedOn, ``ElectronicFiling.noticeReceived,
            ``ElectronicFiling.mustPayElectronically, ``ElectronicFiling.five_free,
            ``ElectronicFiling.employee_not_preparer, ``ElectronicFiling.small_payment,
            ``ElectronicFiling.explain],
          uses := ["R367", "R410", "R411"] },
        { id := "R413", kind := .law, title := "Interpretation rules: tax payable, real property interests, share series, mailing and remittance dates, indirect interests, related financial institutions, and farming and fishing", citation := "ITA 248(2), (4), (4.1), (6), (7), (13), (14), (29)"
          statement := "Tax payable is the tax assessed as varied on objection or appeal; leaseholds are interests in real " ++
            "property but mortgages are not; a series of shares is a class; mail is received when mailed but " ++
            "withholdings and corporate payments are made when the Receiver General receives them; indirect holders " ++
            "are beneficiaries or members for the preferred share rules; corporations kept apart to avoid 112(2.1), " ++
            "(2.2) or 138(6) are related; and combined farming and fishing use counts as either."
          lean := [``InterpretationRules.taxPayable, ``InterpretationRules.RealInterest.counts,
            ``InterpretationRules.classOf, ``InterpretationRules.receivedOn,
            ``InterpretationRules.deemedMember, ``InterpretationRules.deemedRelated,
            ``InterpretationRules.farmingOrFishing, ``InterpretationRules.unvaried,
            ``InterpretationRules.mortgage_not_interest, ``InterpretationRules.mail_when_mailed,
            ``InterpretationRules.explain],
          uses := ["R401", "R412"] },
        { id := "R414", kind := .law, title := "A trust's loss restriction event", citation := "ITA 251.2(1), (2)(b), (3) to (7)"
          statement := "A trust has a loss restriction event when a person or group becomes a majority-interest beneficiary, " ++
            "except through affiliated acquisitions, deaths, variations leaving affiliated majorities, transfers to " ++
            "fresh or commonly controlled entities, grandfathered agreements or investment fund trading; one is " ++
            "deemed when a majority beneficiary becomes an unaffiliated acquirer's subsidiary or several persons get " ++
            "a majority on a distribution; avoidance value is ignored and avoidance rights treated as exercised; and " ++
            "the event is at the start of its day."
          lean := [``TrustLossRestriction.majority, ``TrustLossRestriction.becomes,
            ``TrustLossRestriction.afterStart, ``TrustLossRestriction.Cause.excepted,
            ``TrustLossRestriction.affiliationCounts, ``TrustLossRestriction.subsidiaryEvent,
            ``TrustLossRestriction.distributionEvent, ``TrustLossRestriction.fixedInterest,
            ``TrustLossRestriction.securitiesOk, ``TrustLossRestriction.Fund.investmentFund,
            ``TrustLossRestriction.subsidiary, ``TrustLossRestriction.specifiedRight,
            ``TrustLossRestriction.testedBp, ``TrustLossRestriction.eventAtStartOfDay,
            ``TrustLossRestriction.returnDue, ``TrustLossRestriction.event,
            ``TrustLossRestriction.grandfathered_none, ``TrustLossRestriction.no_change,
            ``TrustLossRestriction.fixed_without_discretion, ``TrustLossRestriction.explain],
          uses := ["R3", "R20", "R413"] },
        { id := "R415", kind := .law, title := "Control and association: specified shares, safeguarding arrangements, executors and trustees, control in fact, simultaneous control, and corporations without share capital", citation := "ITA 256(1.6), (3) to (5), (5.11), (6) to (6.2), (8.1)"
          statement := "Specified-class and term preferred shares are ignored (and are liabilities) for the 256(1.2) tests; " ++
            "control held only to safeguard a debt or shares under an enforceable agreement returning it to arm's " ++
            "length persons is not control or association; common executors of unrelated estates and corporate " ++
            "trustees do not associate; control in fact weighs every factor; whoever controls a parent (or each group " ++
            "member) also controls the subsidiary; and members of a non-share corporation are shareholders."
          lean := [``ControlExceptions.counted, ``ControlExceptions.deemedLiability,
            ``ControlExceptions.Safeguard.applies, ``ControlExceptions.controls,
            ``ControlExceptions.associatedThroughControl, ``ControlExceptions.executorAssociated,
            ``ControlExceptions.trusteeAssociated, ``ControlExceptions.influence,
            ``ControlExceptions.controllers, ``ControlExceptions.groups,
            ``ControlExceptions.participantShares, ``ControlExceptions.safeguard_not_control,
            ``ControlExceptions.counted_le, ``ControlExceptions.trustee_rule, ``ControlExceptions.explain],
          uses := ["R73", "R20", "R414"] },
        { id := "R416", kind := .law, title := "Liquidating a foreign affiliate", citation := "ITA 88(3) to (3.5)"
          statement := "Property a taxpayer receives on a foreign affiliate's liquidation passes at its relevant cost base on a " ++
            "qualifying liquidation (an elected one where the taxpayer owns 90% of each class, or gets 90% of the net " ++
            "distributions with 90% of the votes) or for excluded-property affiliate shares, otherwise at fair market " ++
            "value; the taxpayer's shares are disposed of for the net distributions per share, with any loss nil on a " ++
            "qualifying liquidation; and lower amounts may be elected for affiliate shares up to the capital gain, or " ++
            "ACB for Canadian TCP shares."
          lean := [``AffiliateLiquidation.Liquidation.qualifying, ``AffiliateLiquidation.Property.proceeds,
            ``AffiliateLiquidation.electionValid, ``AffiliateLiquidation.netDistribution,
            ``AffiliateLiquidation.shareProceeds, ``AffiliateLiquidation.shareLoss,
            ``AffiliateLiquidation.qualifying_loss_nil, ``AffiliateLiquidation.unelected,
            ``AffiliateLiquidation.fmv_otherwise, ``AffiliateLiquidation.explain],
          uses := ["R32", "R172", "R183", "R415"] },
        { id := "R417", kind := .law, title := "Winding-up: a later-formed parent, resource pools, cash-method farm inventory, non-arm's length history and amended foreign affiliate designations", citation := "ITA 88(1.3), (1.5) to (1.9)"
          statement := "A parent formed after a subsidiary's loss year is deemed to have existed from then, with the same " ++
            "year-end day and controllers; it continues the subsidiary's resource pools; a cash-method farm's " ++
            "inventory passes at the prorated 28(1)(c) amount plus a designation capped at value; a parent once not " ++
            "at arm's length with someone never was for the bump; and a foreign affiliate designation may be amended " ++
            "within 10 years with reasonable efforts."
          lean := [``WindingUpRules.deemedStart, ``WindingUpRules.deemedYearEnds,
            ``WindingUpRules.inheritedPools, ``WindingUpRules.inventoryCost,
            ``WindingUpRules.armsLengthForBump, ``WindingUpRules.amendmentAllowed,
            ``WindingUpRules.designation, ``WindingUpRules.cost_le_value, ``WindingUpRules.no_history,
            ``WindingUpRules.explain],
          uses := ["R32", "R256", "R416"] },
        { id := "R418", kind := .law, title := "Wholly-owned subsidiaries, amalgamated insurers, foreign mergers followed by a sale outside the group, and same-country foreign mergers of taxable Canadian property", citation := "ITA 87(1.4), (2.2), (8.3) to (8.5)"
          statement := "A subsidiary wholly-owned corporation is owned entirely by the parent and its wholly-owned subsidiaries; " ++
            "an amalgamated insurer continues its predecessors for the insurance provisions; the 87(8) foreign merger " ++
            "rollover is denied where the merged affiliate is sold in the series to an arm's length acquirer or a " ++
            "non-arm's length non-resident outside the exceptions; and related same-country predecessors that jointly " ++
            "elect roll taxable Canadian property shares and trust interests at adjusted cost base and partnership " ++
            "interests at cost."
          lean := [``ForeignMergerRules.whollyOwned, ``ForeignMergerRules.continuesFor,
            ``ForeignMergerRules.armsLength, ``ForeignMergerRules.nonArmsNonResident,
            ``ForeignMergerRules.Sale, ``ForeignMergerRules.Sale.deniesRollover,
            ``ForeignMergerRules.gainOnMerger, ``ForeignMergerRules.newShareCost,
            ``ForeignMergerRules.SameCountry, ``ForeignMergerRules.SameCountry.applies,
            ``ForeignMergerRules.SameCountry.gain, ``ForeignMergerRules.SameCountry.newCost,
            ``ForeignMergerRules.needs_affiliate, ``ForeignMergerRules.rollover_nil,
            ``ForeignMergerRules.applies_nil, ``ForeignMergerRules.needs_election,
            ``ForeignMergerRules.explain],
          uses := ["R191", "R317", "R417"] },
        { id := "R419", kind := .law, title := "Financial institutions' mark-to-market shares, the 112(5.2) proceeds adjustment, share exchanges, synthetic dispositions and partnership share losses", citation := "ITA 112(2.01) to (2.03), (3.12), (5) to (5.4), (7) to (13)"
          statement := "A financial institution deducts no dividend on its mark-to-market shares (tracking property included, " ++
            "taxable preferred shares excluded, insurers' policy-backing shares excepted); on disposing of such a " ++
            "share with substantial or redemption dividends, or of one held under 365 days, its proceeds become A + B " ++
            "− (C − D); synthetic disposition periods of 30 days or more break the holding period; exchanged shares " ++
            "carry dividends and cap the loss reduction by cost base; and a non-capital partnership interest's cost " ++
            "falls by the partner's share of the partnership's share losses."
          lean := [``FinancialInstitutionShares.Share.markToMarket,
            ``FinancialInstitutionShares.insurerException, ``FinancialInstitutionShares.deductionDenied,
            ``FinancialInstitutionShares.held365, ``FinancialInstitutionShares.Disposition,
            ``FinancialInstitutionShares.Disposition.applies, ``FinancialInstitutionShares.Disposition.counts,
            ``FinancialInstitutionShares.Disposition.b,
            ``FinancialInstitutionShares.Disposition.adjustedProceeds,
            ``FinancialInstitutionShares.designationCounted, ``FinancialInstitutionShares.dividendFollowing,
            ``FinancialInstitutionShares.exchangedReduction, ``FinancialInstitutionShares.coveredLots,
            ``FinancialInstitutionShares.deemedLossShare, ``FinancialInstitutionShares.interestCost,
            ``FinancialInstitutionShares.transfereeCost, ``FinancialInstitutionShares.preferred_not_mtm,
            ``FinancialInstitutionShares.not_applies, ``FinancialInstitutionShares.exchanged_le,
            ``FinancialInstitutionShares.interest_le, ``FinancialInstitutionShares.explain],
          uses := ["R63", "R142", "R241", "R418"] },
        { id := "R420", kind := .law, title := "Paid-up capital reductions on term preferred and guaranteed shares, contributed surplus limits, and the 84.1 arm's length, exemption and control rules", citation := "ITA 84(4.2), (4.3), (10), (11), 84.1(2.01), (2.1), (2.2), (3)"
          statement := "A paid-up capital reduction on a financial institution's term preferred share or a guaranteed share is a " ++
            "dividend; contributed surplus for 84(1)(c.3) is cut by public dividends paid beyond retained earnings " ++
            "and, on acquiring connected shares, limited to their paid-up capital over the consideration; issued, " ++
            "elected and chained shares are non-arm's length acquisitions; a reserve-claimed exemption is the lesser " ++
            "of reserve plus twice the deduction and twice the maximum; family holdings are attributed in testing a " ++
            "group of fewer than six; and 84.1(3) restores paid-up capital ground by 84.1(1)(a) as deemed dividends " ++
            "arise."
          lean := [``SurplusStrippingRules.PucReduction, ``SurplusStrippingRules.PucReduction.dividend,
            ``SurplusStrippingRules.PublicDividend.deduction, ``SurplusStrippingRules.surplusFor_c3,
            ``SurplusStrippingRules.connectedSurplus, ``SurplusStrippingRules.Acquisition.nonArms,
            ``SurplusStrippingRules.deemedExemption, ``SurplusStrippingRules.taxpayerShares,
            ``SurplusStrippingRules.inControllingGroup, ``SurplusStrippingRules.pucAddition,
            ``SurplusStrippingRules.redemption_no_dividend, ``SurplusStrippingRules.connected_le,
            ``SurplusStrippingRules.addition_le, ``SurplusStrippingRules.surplus_le,
            ``SurplusStrippingRules.issued_nonArms, ``SurplusStrippingRules.explain],
          uses := ["R18", "R19", "R31", "R54", "R142", "R419"] },
        { id := "R421", kind := .law, title := "Part IV: assessable dividends, subject corporations, the Part IV.1 reduction and partnership dividends", citation := "ITA 186(1.1), (3), (6)"
          statement := "An assessable dividend is the deductible part of a taxable dividend received while private or a subject " ++
            "corporation (a public corporation controlled by individuals); Part IV tax is reduced by 10% of a " ++
            "non-connected dividend, or 30% of a connected payer's refund share, also taxed under Part IV.1; and " ++
            "partnership dividends and shares are allocated to members by their share of the dividends."
          lean := [``PartIVRules.subjectCorporation, ``PartIVRules.assessable, ``PartIVRules.Dividend.tax,
            ``PartIVRules.Dividend.reduction, ``PartIVRules.Dividend.taxPayable, ``PartIVRules.partIVTax,
            ``PartIVRules.memberDividends, ``PartIVRules.memberShares, ``PartIVRules.public_not_subject,
            ``PartIVRules.payable_le, ``PartIVRules.no_partIV1, ``PartIVRules.shares_le,
            ``PartIVRules.explain],
          uses := ["R30", "R157", "R420"] },
        { id := "R422", kind := .law, title := "Foreign currency debts on a loss restriction event", citation := "ITA 111(12)"
          statement := "On a loss restriction event a foreign currency debt is a deemed property with an adjusted cost base of " ++
            "the principal at the current rate (plus earlier 111(12) gains, less earlier losses) and a value of the " ++
            "principal at the rate when borrowed, so an accrued currency loss is realized and an accrued gain may be " ++
            "designated."
          lean := [``ForeignCurrencyDebtLoss.Debt, ``ForeignCurrencyDebtLoss.Debt.a,
            ``ForeignCurrencyDebtLoss.Debt.acb, ``ForeignCurrencyDebtLoss.Debt.value,
            ``ForeignCurrencyDebtLoss.Debt.lossRealized, ``ForeignCurrencyDebtLoss.Debt.designableGain,
            ``ForeignCurrencyDebtLoss.loss_or_gain, ``ForeignCurrencyDebtLoss.same_rate,
            ``ForeignCurrencyDebtLoss.explain],
          uses := ["R109", "R225", "R421"] },
        { id := "R423", kind := .law, title := "Business limit assigned away, and corporations deemed associated for the passive income grind", citation := "ITA 125(3.1), (5.2)"
          statement := "A corporation's business limit is reduced by what it assigns under 125(3.2); and a corporation that " ++
            "lends or transfers property to a related but unassociated corporation, one reason being to reduce the " ++
            "group's adjusted aggregate investment income, is deemed associated with it for the passive income grind."
          lean := [``PassiveGrindAssociation.limitAfterAssignments, ``PassiveGrindAssociation.Related,
            ``PassiveGrindAssociation.Related.deemedAssociated, ``PassiveGrindAssociation.e,
            ``PassiveGrindAssociation.grind, ``PassiveGrindAssociation.limit_le,
            ``PassiveGrindAssociation.own_le, ``PassiveGrindAssociation.no_purpose,
            ``PassiveGrindAssociation.explain],
          uses := ["R72", "R136", "R198", "R415", "R422"] },
        { id := "R424", kind := .law, title := "Connected persons, pertinent loans, partnership lending, the employee share trust and employee ownership trust exceptions, income bonds, and the deemed interest benefit", citation := "ITA 15(2.1), (2.11), (2.14), (2.31), (2.5), (2.51), (2.7), (3), (4), 80.4(1), (1.1), (4), (6) to (8)"
          statement := "Non-arm's length and affiliated persons other than foreign affiliates are connected with a shareholder; " ++
            "an upstream loan by a Canadian subsidiary to its controlling non-resident group, owing after March 28, " ++
            "2012, is a pertinent loan if jointly elected in time; partnership lending is at arm's length only if " ++
            "every member is; employee share trusts and 15-year employee ownership trust buyouts are excepted from " ++
            "15(2); non-deductible income bond payments are dividends; and a loan because of employment or personal " ++
            "services carries a benefit of prescribed-rate interest plus employer-paid interest, less interest paid " ++
            "within 30 days, home loans capped at the rate when received and reset every five years."
          lean := [``LoanBenefitRules.connected, ``LoanBenefitRules.qualifyingCanadianPartnership,
            ``LoanBenefitRules.PertinentLoan.qualifies, ``LoanBenefitRules.armsLengthLending,
            ``LoanBenefitRules.employeeShareTrust, ``LoanBenefitRules.employeeOwnershipTrust,
            ``LoanBenefitRules.partnershipSpecifiedEmployee, ``LoanBenefitRules.incomeBondDividend,
            ``LoanBenefitRules.becauseOfEmployment, ``LoanBenefitRules.Period.rate,
            ``LoanBenefitRules.Period.interest, ``LoanBenefitRules.deemedReceivedYear,
            ``LoanBenefitRules.benefit, ``LoanBenefitRules.homePurchasePart,
            ``LoanBenefitRules.specifiedInterest, ``LoanBenefitRules.fa_not_connected,
            ``LoanBenefitRules.rate_capped, ``LoanBenefitRules.benefit_le, ``LoanBenefitRules.no_election,
            ``LoanBenefitRules.explain],
          uses := ["R46", "R98", "R171", "R179", "R423"] },
        { id := "R425", kind := .law, title := "Bonds bought back, partnerships' Canadian securities, the business investment loss reduction, recovered debts, guarantees and repaid assistance", citation := "ITA 39(3), (4.1), (9), (11) to (13)"
          statement := "Buying back one's own bond below its issue price gives a capital gain, above the greater of principal " ++
            "and issue price a capital loss; a partner's Canadian securities election covers the partnership's; an " ++
            "individual's business investment loss is reduced by earlier capital gains deductions grossed up by era; " ++
            "a recovered 20(4.2) debt gives a taxable capital gain; a guarantee payment for a small business " ++
            "corporation becomes its debt; and assistance repaid after a disposition is a capital loss."
          lean := [``CapitalLossRules.buyBack, ``CapitalLossRules.partnershipCovered,
            ``CapitalLossRules.Era.grossUp, ``CapitalLossRules.available, ``CapitalLossRules.reduction,
            ``CapitalLossRules.bilAfter, ``CapitalLossRules.recoveredGain,
            ``CapitalLossRules.guaranteeDebtSbc, ``CapitalLossRules.repaymentLoss,
            ``CapitalLossRules.reduction_le, ``CapitalLossRules.no_deductions, ``CapitalLossRules.not_sbc,
            ``CapitalLossRules.explain],
          uses := ["R8", "R19", "R36", "R37", "R424"] },
        { id := "R426", kind := .law, title := "A partner's negative cost: professional partnerships, contributions returned in a series, specified members by design, excluded interests and priority; flow-through share gifts", citation := "ITA 40(3.111), (3.13), (3.131), (3.15), (3.19), (3.2), (12)"
          statement := "A capital contribution returned to the member in a series by a loan, distribution or debt is ignored in " ++
            "its adjusted cost base; a member avoiding specified member status is deemed one; an interest in a " ++
            "partnership running the same business since February 22, 1994 without substantial new capital or debt is " ++
            "excluded; 40(3.1) displaces 40(3) and gives way to 98(1)(c); and a gift of flow-through shares gives a " ++
            "further capital gain up to the exemption threshold."
          lean := [``NegativeCostRules.professionalPartnership, ``NegativeCostRules.specifiedMember,
            ``NegativeCostRules.excludedInterest, ``NegativeCostRules.countedContributions,
            ``NegativeCostRules.gainApplies, ``NegativeCostRules.gain,
            ``NegativeCostRules.ordinaryRuleApplies, ``NegativeCostRules.flowThroughGain,
            ``NegativeCostRules.returned_ignored, ``NegativeCostRules.gain_needs_rule,
            ``NegativeCostRules.flowThrough_le, ``NegativeCostRules.explain],
          uses := ["R8", "R101", "R299", "R425"] },
        { id := "R427", kind := .law, title := "Cost of property included in income, dividends in kind, shares for a branch's property, shares of a corporation becoming resident, and corporations formed in a series", citation := "ITA 52(1), (2), (7), (8), 69(14)"
          statement := "An amount in respect of a property's value included in income is added to its cost; a dividend in kind " ++
            "is acquired and disposed of at value; shares received in a 219(1)(l) transfer cost at most the paid-up " ++
            "capital increase; a non-resident's shares of a corporation becoming resident cost their value; and a " ++
            "corporation formed in a series is affiliated from before it began."
          lean := [``CostRules.costWithInclusion, ``CostRules.inKind, ``CostRules.corporationGain,
            ``CostRules.branchShareCost, ``CostRules.immigrationCost, ``CostRules.affiliatedBeforeSeries,
            ``CostRules.stock_dividend, ``CostRules.branch_le, ``CostRules.section7_excluded,
            ``CostRules.explain],
          uses := ["R86", "R154", "R178", "R426"] },
        { id := "R428", kind := .law, title := "Credit ordering: business foreign tax credits claimed, a cooperative's investment tax credit against patronage withholding, and partnership years for assistance", citation := "ITA 126(2.3), 127(6), (23)"
          statement := "A business foreign tax credit claim goes first to the year's business-income tax, then to unused credits " ++
            "earliest first, each only as far as not already claimed; a cooperative may keep patronage withholdings " ++
            "up to its unused investment tax credit, which it reduces; and a partnership's fiscal period is its year " ++
            "for assistance recapture."
          lean := [``CreditOrdering.Unused.left, ``CreditOrdering.applyUnused, ``CreditOrdering.byYear,
            ``CreditOrdering.split, ``CreditOrdering.keepable, ``CreditOrdering.keep,
            ``CreditOrdering.itcAfter, ``CreditOrdering.filingDueMonths, ``CreditOrdering.keep_le,
            ``CreditOrdering.current_first, ``CreditOrdering.applyUnused_length, ``CreditOrdering.explain],
          uses := ["R174", "R205", "R227", "R245", "R427"] },
        { id := "R429", kind := .law, title := "Dividends on term preferred and guaranteed shares of non-residents treated as interest, and pre-1978 income bonds", citation := "ITA 258(2) to (6)"
          statement := "Interest on income bonds and dividends on shares grandfathered from the term preferred rules before " ++
            "November 17, 1978 are term preferred dividends for 112(2.1); and a non-resident corporation's dividend " ++
            "on a financial institution's term preferred share, a grandfathered share, or a guaranteed share held " ++
            "without a substantial interest, that 112(2.2) or (2.4) would deny, is interest rather than a dividend, " ++
            "except its return-of-capital part."
          lean := [``ForeignPreferredDividends.termPreferredDividend, ``ForeignPreferredDividends.Route,
            ``ForeignPreferredDividends.Dividend.interest, ``ForeignPreferredDividends.Dividend.dividend,
            ``ForeignPreferredDividends.interest_le, ``ForeignPreferredDividends.substantial_out,
            ``ForeignPreferredDividends.explain],
          uses := ["R142", "R174", "R419", "R428"] },
        { id := "R430", kind := .law, title := "Bad debts on class 14.1 property, food and transportation reserves, soft costs against rent, the pandemic pause in replacement periods, and worthless shares revived", citation := "ITA 20(4.2), (6), (29), 44(1.01), 50(1.1)"
          statement := "A bad debt on a 13(39) disposition is three-quarters deductible; a reserve for undelivered food, drink " ++
            "or transportation is capped at the year's related receipts; building soft costs denied by 18(3.1) are " ++
            "deductible up to the building's rental income; the replacement property periods do not run from March " ++
            "15, 2020 to March 12, 2022; and a share claimed worthless under 50(1)(b)(iii) is deemed sold at its old " ++
            "cost if the business resumes within 24 months."
          lean := [``ReserveRecoveryRules.badDebt14_1, ``ReserveRecoveryRules.foodTransportReserve,
            ``ReserveRecoveryRules.softCostDeduction, ``ReserveRecoveryRules.pausedDays,
            ``ReserveRecoveryRules.extendedDeadline, ``ReserveRecoveryRules.inTime,
            ``ReserveRecoveryRules.revivalGain, ``ReserveRecoveryRules.badDebt_le,
            ``ReserveRecoveryRules.soft_le, ``ReserveRecoveryRules.no_revival,
            ``ReserveRecoveryRules.explain],
          uses := ["R28", "R37", "R78", "R257", "R307", "R429"] },
        { id := "R431", kind := .law, title := "Interest capacity and adjusted taxable income carried up on a winding-up", citation := "ITA 88(1.11), (1.12)"
          statement := "On an 88(1.1) winding-up, the subsidiary's excess, absorbed and transferred capacity counts toward the " ++
            "parent's cumulative unused excess capacity in the parent year in which each subsidiary year ended; and " ++
            "when the parent deducts an inherited non-capital loss, the 18.2(1) adjusted taxable income addition uses " ++
            "the subsidiary's interest and add-back amounts for its loss year."
          lean := [``WindUpInterestCapacity.Capacity, ``WindUpInterestCapacity.Capacity.unused,
            ``WindUpInterestCapacity.combined, ``WindUpInterestCapacity.cumulative,
            ``WindUpInterestCapacity.additionH, ``WindUpInterestCapacity.parentAdditionH,
            ``WindUpInterestCapacity.cumulative_mono, ``WindUpInterestCapacity.additionH_le,
            ``WindUpInterestCapacity.explain],
          uses := ["R32", "R144", "R190", "R320", "R430"] },
        { id := "R432", kind := .law, title := "Vessel conversion classes, the vessel proceeds election, and the pandemic pause in depreciable replacement periods", citation := "ITA 13(4.01), (14), (16), (17)"
          statement := "A vessel's conversion costs form a separate class that rejoins the vessel's class on its disposition; " ++
            "the owner may elect to credit a vessel's proceeds to another vessel class it owns, deferring recapture; " ++
            "and the 13(4) replacement period does not run from March 15, 2020 to March 12, 2022."
          lean := [``VesselClasses.pausedDays, ``VesselClasses.extendedDeadline, ``VesselClasses.Vessel,
            ``VesselClasses.Vessel.mergedUcc, ``VesselClasses.Vessel.recapture,
            ``VesselClasses.Vessel.otherClassUcc, ``VesselClasses.election_helps,
            ``VesselClasses.conversion_shelters, ``VesselClasses.explain],
          uses := ["R96", "R122", "R430", "R431"] },
        { id := "R433", kind := .law, title := "Limited partners not carrying on the partnership's business, small taints on partnership interest sales, and wholly owned corporations for 85(1)", citation := "ITA 253.1(1), (2), 100(1.2), 85(1.3)"
          statement := "A trust or corporation with limited liability does not carry on a partnership's business merely by " ++
            "holding its interest, nor does a charity at arm's length with the general partners holding at most 20%; " ++
            "100(1) does not apply to a sale to a partnership or non-discretionary trust whose exempt or non-resident " ++
            "taint is at most 10%; and a wholly owned corporation for 85(1) is owned by the taxpayer and its wholly " ++
            "owned corporations, directors' qualifying shares aside."
          lean := [``LimitedPartnerRules.notCarryingOn, ``LimitedPartnerRules.charityNotCarryingOn,
            ``LimitedPartnerRules.section100Applies, ``LimitedPartnerRules.Holder,
            ``LimitedPartnerRules.whollyOwned, ``LimitedPartnerRules.charity_cap,
            ``LimitedPartnerRules.small_taint, ``LimitedPartnerRules.explain],
          uses := ["R17", "R103", "R432"] },
        { id := "R434", kind := .law, title := "Farm and fishing property passing from a spousal trust to the settlor's child or back to a parent, NISA accounts, and designated order of depreciable dispositions on death", citation := "ITA 70(9.1), (9.11), (9.3), (9.31), (9.6), (12), (14)"
          statement := "Farm or fishing land, depreciable property, family farm or fishing corporation shares and partnership " ++
            "interests passing from a spousal trust to the settlor's resident child roll over at adjusted cost base " ++
            "or the depreciable amount, or an elected amount up to fair market value, a non-residual partnership " ++
            "interest not being disposed of; the same applies to rollover property passing back to a parent on " ++
            "election; a NISA account counts as nil in the family farm corporation test; and depreciable properties " ++
            "of a class disposed of on death are taken one at a time in the designated order."
          lean := [``FarmTrustRollovers.Kind, ``FarmTrustRollovers.Recipient, ``FarmTrustRollovers.Transfer,
            ``FarmTrustRollovers.Transfer.proceeds, ``FarmTrustRollovers.Transfer.recipientCost,
            ``FarmTrustRollovers.familyFarmCorporation, ``FarmTrustRollovers.sequentialAmounts,
            ``FarmTrustRollovers.no_election_floor, ``FarmTrustRollovers.clamp_le,
            ``FarmTrustRollovers.other_no_rollover, ``FarmTrustRollovers.nisa_ignored,
            ``FarmTrustRollovers.sequential_length, ``FarmTrustRollovers.explain],
          uses := ["R283", "R433"] },
        { id := "R435", kind := .law, title := "Capital interests in trusts: adjusted cost base and cost, losses reduced by designated dividends, and losses that accrued in a trust", citation := "ITA 107(1), (1.1), (6)"
          statement := "A capital interest in a personal trust has an adjusted cost base for a gain of at least its cost amount " ++
            "less 53(2)(g.1) amounts, and a nil cost unless elected or bought; a loss on it is reduced by the " ++
            "dividends the trust designated to the holder (for a corporation, the 112-deductible 104(19) dividends " ++
            "and 104(20) amounts), net of those already used, and the same for a partner's share; and a loss on any " ++
            "property is reduced by the part that accrued while a non-resident trust held it outside taxable Canadian " ++
            "property, or a trust in which the vendor's affiliated group had no interest."
          lean := [``TrustInterestLosses.acbForGain, ``TrustInterestLosses.Holder,
            ``TrustInterestLosses.Designations.counted, ``TrustInterestLosses.reducedLoss,
            ``TrustInterestLosses.inventoryCostAmount, ``TrustInterestLosses.interestCost,
            ``TrustInterestLosses.TrustPeriod.taints, ``TrustInterestLosses.vendorLoss,
            ``TrustInterestLosses.reduced_le, ``TrustInterestLosses.mft_untouched,
            ``TrustInterestLosses.vendor_le, ``TrustInterestLosses.acb_ge, ``TrustInterestLosses.explain],
          uses := ["R63", "R89", "R91", "R434"] },
        { id := "R436", kind := .law, title := "Trust distributions: depreciable property's capital cost, elections out of the rollover, spousal and alter ego trusts, non-resident beneficiaries, and the trust's income election", citation := "ITA 107(2)(d), (2.001), (2.002), (2.11), (4), (5), (5.1)"
          statement := "Depreciable property rolled out of a trust keeps the trust's capital cost, the excess deemed allowed; a " ++
            "resident trust (or one distributing taxable Canadian or Canadian business property) may elect out of the " ++
            "rollover, and a beneficiary of a non-resident trust may for other property, its interest then costing " ++
            "nil; distributions by life-interest trusts to others and to non-residents are at value; a resident trust " ++
            "may keep the gains on those distributions out of its allocable income; and its instalment base ignores " ++
            "the non-resident rule."
          lean := [``DistributionExceptions.Distribution, ``DistributionExceptions.Distribution.trustOptsOut,
            ``DistributionExceptions.Distribution.beneficiaryOptsOut,
            ``DistributionExceptions.Distribution.lifeTrustRule,
            ``DistributionExceptions.Distribution.nonResidentRule,
            ``DistributionExceptions.Distribution.atValue, ``DistributionExceptions.depreciableCost,
            ``DistributionExceptions.allocableIncome, ``DistributionExceptions.instalmentTax,
            ``DistributionExceptions.rollover_default, ``DistributionExceptions.nonresident_at_value,
            ``DistributionExceptions.depreciable_keeps, ``DistributionExceptions.allocable_le,
            ``DistributionExceptions.explain],
          uses := ["R89", "R435"] },
        { id := "R437", kind := .law, title := "SIFT trust wind-ups: distributions of a single class of shares, and wind-ups into a corporate beneficiary as a subsidiary", citation := "ITA 107(3), (3.1), 88.1"
          statement := "A SIFT trust wind-up event distributing one class of a taxable Canadian corporation's shares within 60 " ++
            "days rolls out: the trust disposes at adjusted cost base, the unitholder at its interest's cost amount, " ++
            "taking the shares at that cost (or the trust's cost, for a sole qualifying beneficiary); and a trust " ++
            "whose only beneficiary is a taxable Canadian corporation may instead be wound up into it under 88(1) as " ++
            "a public subsidiary, with no gain on the interest and a bump."
          lean := [``SiftWindUps.Distribution, ``SiftWindUps.Distribution.inTime,
            ``SiftWindUps.Distribution.windsUpLikeSubsidiary, ``SiftWindUps.Distribution.shareRollover,
            ``SiftWindUps.Amounts.shareCost, ``SiftWindUps.tcpMonths, ``SiftWindUps.CorporateWindUp.bump,
            ``SiftWindUps.not_both, ``SiftWindUps.cost_from, ``SiftWindUps.bump_le, ``SiftWindUps.late,
            ``SiftWindUps.explain],
          uses := ["R32", "R89", "R436"] },
        { id := "R438", kind := .law, title := "Non-resident trusts deemed resident: contributors and beneficiaries, entry, electing trusts, ceasing to be deemed resident, and the recovery limit", citation := "ITA 94(1), (3), (5) to (8)"
          statement := "A non-resident trust (not an exempt foreign trust) with a resident contributor, or a resident " ++
            "beneficiary while there is a connected contributor, is deemed resident for the year: on entry after a " ++
            "non-resident year it is deemed to dispose of its non-excluded property at value; its resident " ++
            "contributors (other than electing ones) and beneficiaries share its liability, capped for small " ++
            "contributors and beneficiaries at what they received or contributed less amounts recovered; an electing " ++
            "trust is taxed only on its resident portion; and it ceases to be resident when it loses them or becomes " ++
            "an exempt foreign trust."
          lean := [``NonResidentTrusts.Contribution.atNonResidentTime,
            ``NonResidentTrusts.Contributor.residentContributor, ``NonResidentTrusts.Contributor.connected,
            ``NonResidentTrusts.Trust.hasResidentBeneficiary, ``NonResidentTrusts.Trust.deemedResident,
            ``NonResidentTrusts.Trust.jointlyLiable, ``NonResidentTrusts.entryGain,
            ``NonResidentTrusts.residentIncome, ``NonResidentTrusts.ceasesToBeResident,
            ``NonResidentTrusts.newYear, ``NonResidentTrusts.Person.recoveryLimit,
            ``NonResidentTrusts.Person.capped, ``NonResidentTrusts.Person.recoverable,
            ``NonResidentTrusts.exempt_not_deemed, ``NonResidentTrusts.resident_not_deemed,
            ``NonResidentTrusts.recoverable_le, ``NonResidentTrusts.electing_le, ``NonResidentTrusts.explain],
          uses := ["R86", "R371", "R436"] },
        { id := "R439", kind := .law, title := "Non-resident trusts: what counts as a contribution, by whom, and for how much", citation := "ITA 94(2)"
          statement := "Value shifts, transfers through intermediaries for tax reasons, guarantees, non-exempt services, " ++
            "issuances and purchases of fixed interests are contributions to a non-resident trust at their values; a " ++
            "transfer made at another's direction to avoid 94, to provide employee benefits, or by a controlled " ++
            "foreign affiliate at a resident's direction, or by a trust or partnership, is made jointly with that " ++
            "person or its contributors or members; and arm's length sales, ordinary-course financial institution " ++
            "loans and promoters' required units are not contributions."
          lean := [``DeemedContributions.Transaction, ``DeemedContributions.Transaction.amount,
            ``DeemedContributions.Joint, ``DeemedContributions.Joint.applies,
            ``DeemedContributions.contributors, ``DeemedContributions.stillContribution,
            ``DeemedContributions.total, ``DeemedContributions.exempt_service, ``DeemedContributions.sfi_loan,
            ``DeemedContributions.transferor_first, ``DeemedContributions.undirected,
            ``DeemedContributions.explain],
          uses := ["R438"] },
        { id := "R440", kind := .law, title := "Non-resident trusts: reversionary and restricted property, contributors who arrive within 60 months, trust-to-trust transfers, electing contributors and joint contributors", citation := "ITA 94(8.1), (8.2), (9), (10) to (13), (16), (17)"
          statement := "Property that may revert to a resident is restricted property transferred at non-arm's length; " ++
            "restricted property is contributed at its highest value through the third calendar year after; a " ++
            "contributor arriving within 60 months is connected for the earlier years; a deemed-resident trust's " ++
            "transfer to another trust to avoid 94 makes it and its contributors contributors to the new trust; an " ++
            "electing contributor includes its share of the trust's income net of loss deductions, with designated " ++
            "foreign-source income and tax passing in proportion; and joint contributors answer for each other's tax " ++
            "on the contribution."
          lean := [``ElectingContributors.HeldProperty.reversionary,
            ``ElectingContributors.restrictedContribution, ``ElectingContributors.nonResidentTimeAt,
            ``ElectingContributors.Transfer.applies, ``ElectingContributors.Transfer.inherited,
            ``ElectingContributors.Contribution.share, ``ElectingContributors.electingIncome,
            ``ElectingContributors.foreignSource, ``ElectingContributors.foreignTaxPassed,
            ``ElectingContributors.jointRecoverable, ``ElectingContributors.restricted_ge,
            ``ElectingContributors.foreignTax_le, ``ElectingContributors.arrival_connects,
            ``ElectingContributors.joint_le, ``ElectingContributors.explain],
          uses := ["R174", "R438", "R439"] },
        { id := "R441", kind := .law, title := "The 2025 denial for qualified small business and farm or fishing gains realized before June 25, 2024 through straddling partnerships and trusts", citation := "ITA 110.6(32), (33)"
          statement := "An individual's 2025 taxable capital gains from qualified small business corporation shares or qualified " ++
            "farm or fishing property disposed of before June 25, 2024 by a partnership or trust whose year straddles " ++
            "2024 get no capital gains deduction for their excess over the 110.6(2)(a) room computed at $522,145."
          lean := [``FlowThroughGains2025.Facts, ``FlowThroughGains2025.Facts.oldRoom,
            ``FlowThroughGains2025.Facts.deniedExcess, ``FlowThroughGains2025.Facts.allowed,
            ``FlowThroughGains2025.allowed_le, ``FlowThroughGains2025.allowed_le_old,
            ``FlowThroughGains2025.explain],
          uses := ["R19", "R299"] },
        { id := "R442", kind := .law, title := "Back-to-back arrangements under Part XIII: relevant and ultimate funders and licensors, redeemable shares as debt, and shares and debts linked to a royalty", citation := "ITA 212(3.8), (3.81), (3.92) to (3.94)"
          statement := "An ultimate funder is a relevant funder other than the immediate funder that is not itself a debtor " ++
            "under the arrangements, or has a positive 212(3.2) C; a relevant funder's retractable, redeemable or " ++
            "convertible shares are a debt at their value; a licensor's shares or debt whose return tracks the " ++
            "royalty or the licensed property, or that the royalty arrangement depends on, held at non-arm's length " ++
            "or for a tax purpose, are a relevant royalty arrangement; and an ultimate licensor is a relevant " ++
            "licensor that is not itself a licensee."
          lean := [``BackToBackLinks.FunderRole.relevant, ``BackToBackLinks.Funder.ultimate,
            ``BackToBackLinks.specifiedShare, ``BackToBackLinks.shareDebt,
            ``BackToBackLinks.LinkedInstrument.isRoyaltyArrangement, ``BackToBackLinks.ultimateLicensor,
            ``BackToBackLinks.royaltyPayment, ``BackToBackLinks.immediate_not_ultimate,
            ``BackToBackLinks.arms_length_needs_purpose, ``BackToBackLinks.plain_share,
            ``BackToBackLinks.explain],
          uses := ["R284", "R441"] },
        { id := "R443", kind := .law, title := "A non-resident parent's Canadian-dollar borrowing on-lent to its Canadian lending subsidiary", citation := "ITA 218"
          statement := "Where a non-resident parent borrows in Canadian dollars from a Canadian resident (or a non-resident " ++
            "insurer in Canada) and on-lends at the same rate to its wholly owned Canadian lending subsidiary, " ++
            "directly or through a wholly owned Canadian holding company, the parent is the subsidiary's agent and " ++
            "the interest is paid by the subsidiary straight to the creditor, if the parent and creditor elect, for " ++
            "interest paid no more than 12 months before the election."
          lean := [``ParentLendingSubsidiary.Route, ``ParentLendingSubsidiary.Arrangement,
            ``ParentLendingSubsidiary.Arrangement.elected, ``ParentLendingSubsidiary.Arrangement.applies,
            ``ParentLendingSubsidiary.Arrangement.paidToNonResident, ``ParentLendingSubsidiary.needs_election,
            ``ParentLendingSubsidiary.other_route, ``ParentLendingSubsidiary.explain],
          uses := ["R82", "R442"] },
        { id := "R444", kind := .law, title := "Non-resident surplus stripping through trusts and partnerships, the paid-up capital add-back, deemed ownership for group control, and hybrid interest as a dividend", citation := "ITA 212.1(2), (3)(b) to (d), (5) to (7), 214(18)"
          statement := "Paid-up capital ground under 212.1(1.1)(b) is restored by the extra deemed dividends later paid to " ++
            "non-residents; a non-resident's family, trusts, controlled corporations and partnerships' shares are its " ++
            "for group control; holders of trusts and partnerships are treated as selling, buying and owning their " ++
            "proportionate share of the conduit's Canadian shares and consideration, a discretionary interest set up " ++
            "to avoid the rule counting as the whole; and interest denied by 18.4(4) is a dividend for Part XIII."
          lean := [``StrippingConduits.pucAddBack, ``StrippingConduits.Holder,
            ``StrippingConduits.attributedShares, ``StrippingConduits.groupControl,
            ``StrippingConduits.Interest.portion, ``StrippingConduits.Interest.sharesTraded,
            ``StrippingConduits.Interest.sharesOwned, ``StrippingConduits.saleThroughInterest,
            ``StrippingConduits.hybridSplit, ``StrippingConduits.addBack_le, ``StrippingConduits.portion_le,
            ``StrippingConduits.discretionary_whole, ``StrippingConduits.hybrid_adds,
            ``StrippingConduits.explain],
          uses := ["R82", "R115", "R186", "R443"] },
        { id := "R445", kind := .law, title := "Debt forgiveness: the residual balance and directed persons' attributes, partnership members' deduction, the Minister's designations, partnership capital property, SIFT subsidiary trust debts, and assessing transfers", citation := "ITA 80(14), (14.1), (15), (16), (18), 80.01(5.1), 80.04(12) to (14)"
          statement := "The residual balance is the directed persons' gross tax attributes (what their losses and pools would " ++
            "absorb of the year's forgiven amounts) less what has been used; a partnership member may deduct up to " ++
            "its 80(13) share, taking that as its own forgiven amount; the Minister designates to the maximum for a " ++
            "debtor claiming 61.2 or 61.3; a partnership's ACB grind is capped at the property's accrued loss; a SIFT " ++
            "wind-up entity's debt from its subsidiary trust is, on election, settled at its cost with unpaid " ++
            "interest; and 80.04 transfers can be assessed at any time."
          lean := [``ForgivenessRemnants.grossTaxAttributes, ``ForgivenessRemnants.residualBalance,
            ``ForgivenessRemnants.memberDeduction, ``ForgivenessRemnants.partnershipCapitalDesignation,
            ``ForgivenessRemnants.designations, ``ForgivenessRemnants.siftDebtPayment,
            ``ForgivenessRemnants.memberAssessable, ``ForgivenessRemnants.gross_le,
            ``ForgivenessRemnants.member_le, ``ForgivenessRemnants.capital_le,
            ``ForgivenessRemnants.minister_max, ``ForgivenessRemnants.explain],
          uses := ["R137", "R138", "R139", "R140", "R437", "R444"] },
        { id := "R446", kind := .law, title := "Insurers' 2023 transition of specified debt obligations to mark-to-market: the transition amount, its five-year reversal, successors, ceasing to be an insurer, and the transition-year disposition", citation := "ITA 142.5(8.1), (8.2), 142.51"
          statement := "An insurer whose specified debt obligations first become mark-to-market property in its first year " ++
            "beginning after 2022 includes (or deducts) the base-year excess of their cost amount over value (or the " ++
            "reverse), reversing it pro rata over 1,825 days, carried on by an insurer successor on a winding-up, " ++
            "amalgamation or business transfer, and reversed at once if it ceases to be an insurer or the property " ++
            "stops being marked to market; and its unrecovered reserves and write-offs on a debt deemed disposed of " ++
            "in that year are income."
          lean := [``InsurerTransition.Holding, ``InsurerTransition.transitionAmount,
            ``InsurerTransition.transitionYearAdjustment, ``InsurerTransition.reversal,
            ``InsurerTransition.remaining, ``InsurerTransition.Successor.continues,
            ``InsurerTransition.acceleratedByStatusChange, ``InsurerTransition.reserveRecapture,
            ``InsurerTransition.full_reversal, ``InsurerTransition.no_days, ``InsurerTransition.none_stops,
            ``InsurerTransition.explain],
          uses := ["R241", "R445"] },
        { id := "R447", kind := .law, title := "Section 85 elections: the deadline, late and amended elections and their penalty; and non-residents stripping demutualization shares", citation := "ITA 85(6) to (9), 212.2"
          statement := "An 85(1) or (2) election is due by the electors' earliest filing-due date, may be filed up to 3 years " ++
            "late (or later, or amended, if just and equitable) with a penalty of the lesser of 1/4% of the value " ++
            "over the elected amount per month late and $100 a month up to $8,000; and a non-resident's sale of " ++
            "shares in an expected series involving demutualization shares to a Canadian buyer is a deemed dividend " ++
            "of the proceeds over the shares' paid-up capital."
          lean := [``RolloverElections.Status, ``RolloverElections.Status.valid, ``RolloverElections.penalty,
            ``RolloverElections.balanceOwing, ``RolloverElections.Disposition,
            ``RolloverElections.Disposition.applies, ``RolloverElections.Disposition.dividend,
            ``RolloverElections.penalty_cap, ``RolloverElections.on_time_penalty,
            ``RolloverElections.dividend_le, ``RolloverElections.explain],
          uses := ["R17", "R115", "R446"] },
        { id := "R448", kind := .law, title := "Non-resident trusts: where deemed residence does not reach, the year of ceasing, widely held listed property, and the anti-avoidance rules", citation := "ITA 94(4), (5.2), (14), (15)"
          statement := "A deemed-resident trust is resident for taxing its income but not for 75(2), 128.1, 70(6), 73(1), " ++
            "others' withholding and the entity definitions; the year it ceases has a 90-day filing window after the " ++
            "next year; widely held, publicly traded listed shares and interests (150 holders of $500, the group " ++
            "holding at most 10%) and property the Minister accepts are not restricted property; and holdings made to " ++
            "meet those tests do not count, restricted property's income in an exempt trust is the contributor's, and " ++
            "an exempt trust losing fixed interests includes its growth with an interest charge."
          lean := [``NonResidentTrustLimits.Purpose, ``NonResidentTrustLimits.residentFor,
            ``NonResidentTrustLimits.returnOnTime, ``NonResidentTrustLimits.payableInCeasingYear,
            ``NonResidentTrustLimits.Listed.notRestricted, ``NonResidentTrustLimits.ministerExcepted,
            ``NonResidentTrustLimits.contributorInclusion,
            ``NonResidentTrustLimits.lostFixedInterestInclusion, ``NonResidentTrustLimits.notionalExcess,
            ``NonResidentTrustLimits.only_income, ``NonResidentTrustLimits.small_float,
            ``NonResidentTrustLimits.inclusion_le, ``NonResidentTrustLimits.explain],
          uses := ["R438", "R440", "R447"] },
        { id := "R449", kind := .law, title := "Foreign divisions of non-resident corporations, and late pertinent loan or indebtedness elections", citation := "ITA 15(1.5), (2.12), (2.13), (2.15)"
          statement := "When a non-resident corporation divides under foreign law, a shareholder receiving new shares has a " ++
            "dividend in kind (pro rata) or a benefit (otherwise) equal to their value, the original corporation has " ++
            "no gain on distributing them, and property passing to a new corporation moves at fair market value; a " ++
            "late election to treat a loan as a pertinent loan or indebtedness is on time if made within three years " ++
            "with a $100-a-month penalty paid; and amalgamated and wound-up corporations continue their predecessors " ++
            "for those rules."
          lean := [``ForeignDivisions.Division, ``ForeignDivisions.Treatment,
            ``ForeignDivisions.Division.treatment, ``ForeignDivisions.Treatment.amount,
            ``ForeignDivisions.distributionGain, ``ForeignDivisions.proceeds, ``ForeignDivisions.newCost,
            ``ForeignDivisions.propertyGain, ``ForeignDivisions.penalty, ``ForeignDivisions.lateElectionValid,
            ``ForeignDivisions.Reorganization, ``ForeignDivisions.continues, ``ForeignDivisions.amount_eq,
            ``ForeignDivisions.cost_eq_proceeds, ``ForeignDivisions.penalty_mono, ``ForeignDivisions.unpaid,
            ``ForeignDivisions.explain],
          uses := ["R32", "R33", "R424", "R448"] },
        { id := "R450", kind := .law, title := "Continuity on rollovers and amalgamations: depreciable cost, employees' tools, the interest-limit loss add-back, and subject corporations", citation := "ITA 85(5), (5.1), 87(2.12), 186(5)"
          statement := "Depreciable property rolled into a corporation for less than its capital cost keeps the transferor's " ++
            "capital cost, the shortfall deemed allowance already claimed (an employee's tools likewise at their " ++
            "original cost); an amalgamated corporation deducting a predecessor's loss computes the 18.2 add-back " ++
            "with that predecessor's loss year; and a subject corporation is private for 87(2)(aa) and 129, its " ++
            "non-eligible refundable dividend tax on hand leaving out the Part I refundable portion."
          lean := [``CostContinuity.Transfer, ``CostContinuity.Transfer.capitalCost,
            ``CostContinuity.Transfer.deemedAllowance, ``CostContinuity.Transfer.undepreciated,
            ``CostContinuity.LossYear, ``CostContinuity.addBack, ``CostContinuity.amalgamatedAddBack,
            ``CostContinuity.Purpose, ``CostContinuity.deemedPrivate, ``CostContinuity.subjectNerdtoh,
            ``CostContinuity.no_double, ``CostContinuity.addBack_le, ``CostContinuity.subject_le,
            ``CostContinuity.explain],
          uses := ["R17", "R24", "R45", "R111", "R144", "R421", "R449"] },
        { id := "R451", kind := .law, title := "Synthetic dispositions, and who is a limited partner for a partner's negative cost", citation := "ITA 80.6, 248(1) \"synthetic disposition arrangement\", \"synthetic disposition period\", 40(3.14)"
          statement := "An arrangement by the taxpayer (or a non-arm's length party, for that purpose) eliminating substantially " ++
            "all its risk of loss and opportunity for gain on a property for a year or more deems the property " ++
            "disposed of and reacquired at fair market value, unless no gain or income would result, it is " ++
            "mark-to-market property, a lease of tangible property, a 51(1) exchange, or the property is disposed of " ++
            "under the arrangement within the year; and a member is a limited partner for 40(3.1) if, then or within " ++
            "three years, its liability is limited by law (beyond limited liability partnership protection), it is " ++
            "protected from loss, it exists to limit liability, or it avoids the rule by a disposition."
          lean := [``SyntheticDispositions.Arrangement, ``SyntheticDispositions.Arrangement.isSynthetic,
            ``SyntheticDispositions.Exception, ``SyntheticDispositions.deemedDisposition,
            ``SyntheticDispositions.deemedGain, ``SyntheticDispositions.newCost,
            ``SyntheticDispositions.Member, ``SyntheticDispositions.Member.isLimitedPartner,
            ``SyntheticDispositions.short_period, ``SyntheticDispositions.excepted,
            ``SyntheticDispositions.cost_bumped, ``SyntheticDispositions.llp_general,
            ``SyntheticDispositions.explain],
          uses := ["R101", "R419", "R426", "R450"] },
        { id := "R452", kind := .law, title := "Part XIII.2: non-resident investors in Canadian property mutual funds", citation := "ITA 218.3"
          statement := "A distribution by a listed mutual fund more than half of whose value is Canadian real, resource or " ++
            "timber property, to a non-resident investor, not otherwise taxed under Part I or XIII, is a nil-cost " ++
            "disposition taxed at 15% and withheld by the payer; an investor filing on time pays 15% of its " ++
            "distributions less its losses on the investments (capped at the distributions since acquiring them) and " ++
            "unused losses, recovering any excess withheld, and recovers up to three earlier years' tax, oldest " ++
            "first, against a later year's net loss; and a resident partner's share of a partnership's tax is " ++
            "credited against its Part I tax."
          lean := [``PropertyFundInvestors.Investment, ``PropertyFundInvestors.Investment.qualifies,
            ``PropertyFundInvestors.assessable, ``PropertyFundInvestors.fifteen,
            ``PropertyFundInvestors.fundLoss, ``PropertyFundInvestors.flatTax,
            ``PropertyFundInvestors.withheld, ``PropertyFundInvestors.Year,
            ``PropertyFundInvestors.Year.electiveTax, ``PropertyFundInvestors.Year.refund,
            ``PropertyFundInvestors.Year.carrybackRefund, ``PropertyFundInvestors.applyRefund,
            ``PropertyFundInvestors.memberCredit, ``PropertyFundInvestors.elective_le_flat,
            ``PropertyFundInvestors.carryback_le, ``PropertyFundInvestors.withheld_eq,
            ``PropertyFundInvestors.fundLoss_le, ``PropertyFundInvestors.explain],
          uses := ["R82", "R382", "R451"] },
        { id := "R453", kind := .law, title := "Crystallizing small business corporation shares when the corporation goes public", citation := "ITA 48.1"
          statement := "An individual holding capital property shares of a small business corporation that stops being one " ++
            "because shares are listed on a designated stock exchange may elect, by its filing-due date, to dispose " ++
            "of and reacquire them at the greater of their cost and the lesser of their value and a designated " ++
            "amount; a late election within two years is on time with the estimated penalty paid, the penalty being " ++
            "the lesser of 1/4 of 1% of the gain and $100 for each month late."
          lean := [``GoingPublicElection.Share, ``GoingPublicElection.Share.eligible,
            ``GoingPublicElection.Share.proceeds, ``GoingPublicElection.Share.gain,
            ``GoingPublicElection.Share.newCost, ``GoingPublicElection.penalty,
            ``GoingPublicElection.lateValid, ``GoingPublicElection.balanceDue,
            ``GoingPublicElection.proceeds_ge_cost, ``GoingPublicElection.proceeds_le_value,
            ``GoingPublicElection.penalty_capped, ``GoingPublicElection.explain],
          uses := ["R19", "R66", "R452"] },
        { id := "R454", kind := .law, title := "Farm property passing within the family: depreciable cost, NISA funds, family farm users, and a minor child's farm gains", citation := "ITA 73(2), (5), 70(5.4), (9.8), 75.1"
          statement := "Depreciable property rolled to a spouse or child below the transferor's capital cost keeps that cost, " ++
            "the excess deemed allowed; disposing of a NISA Fund No. 2 interest is a payout of its balance, except on " ++
            "a marriage breakdown with the election (nothing) or to a corporation under 85 (the proceeds), and at " ++
            "death the balance is paid out; property used principally in Canadian farming or fishing by the family " ++
            "farm corporation or partnership of the individual, its spouse, child or parent is used by the individual " ++
            "for the farm rollovers and the capital gains deduction; and a minor child's net gains or losses on farm " ++
            "or fishing property rolled to it below value under 73(3) or (4) are the transferor's."
          lean := [``FamilyFarmRules.capitalCost, ``FamilyFarmRules.deemedAllowed,
            ``FamilyFarmRules.Disposition, ``FamilyFarmRules.deemedPaid, ``FamilyFarmRules.FamilyMember,
            ``FamilyFarmRules.User, ``FamilyFarmRules.FamilyMember.counts, ``FamilyFarmRules.usedByIndividual,
            ``FamilyFarmRules.ChildYear, ``FamilyFarmRules.ChildYear.applies,
            ``FamilyFarmRules.ChildYear.transferorGain, ``FamilyFarmRules.ChildYear.transferorLoss,
            ``FamilyFarmRules.ChildYear.childGains, ``FamilyFarmRules.cost_kept,
            ``FamilyFarmRules.leased_to_child_corp, ``FamilyFarmRules.breakdown_elected,
            ``FamilyFarmRules.one_side, ``FamilyFarmRules.explain],
          uses := ["R13", "R24", "R283", "R434", "R453"] },
        { id := "R455", kind := .law, title := "Short-term rentals: 2024 compliance relief and reassessment", citation := "ITA 67.7(3), (4)"
          statement := "A short-term rental in a province or municipality requiring registration, a licence or a permit that " ++
            "complies with all of them by December 31, 2024 is not non-compliant for 2024, so none of its 2024 " ++
            "expenses is denied; and the Minister may reassess any year to deny non-compliant amounts."
          lean := [``RentalRelief2024.Rental, ``RentalRelief2024.Rental.relieved,
            ``RentalRelief2024.Rental.days2024, ``RentalRelief2024.Rental.denied,
            ``RentalRelief2024.reassessable, ``RentalRelief2024.relieved_nil, ``RentalRelief2024.denied_le,
            ``RentalRelief2024.explain],
          uses := ["R352", "R454"] },
        { id := "R456", kind := .law, title := "The refundable research credit for corporations associated only through rights to shares", citation := "ITA 127.1(2.1), (2.2), (2.3)"
          statement := "A CCPC associated with another corporation only through 256(1.2)(a), sharing shareholders with it but " ++
            "with at least one shareholder of either not a shareholder of the other, is not associated with it for " ++
            "the part of its refundable investment tax credit in respect of qualified expenditures, if the Minister " ++
            "is satisfied they are not otherwise associated and the differing shareholders are not there to meet this " ++
            "rule or 127(10.22)."
          lean := [``RefundAssociation.Pair, ``RefundAssociation.Pair.dissociated,
            ``RefundAssociation.Pair.associatedForRefund, ``RefundAssociation.Pair.countedCapital,
            ``RefundAssociation.needs_minister, ``RefundAssociation.counted_ge, ``RefundAssociation.explain],
          uses := ["R73", "R166", "R311", "R455"] },
        { id := "R457", kind := .law, title := "Winding up a subsidiary: resource property, partnership interests, financial institutions' debts, and the bump on a partnership interest", citation := "ITA 88(1)(a)(i), (a.1) to (a.3), (c)(i), (d)(ii.1), (e)"
          statement := "On a section 88 winding-up, resource property is distributed for nil, other property at its cost amount, " ++
            "while partnership interests (and, between financial institutions, specified debt obligations) are not " ++
            "disposed of and keep their cost; the parent's cost of other property is the proceeds less any section 80 " ++
            "reduction, plus the bump; and a partnership interest's value for the bump limit leaves out the accrued " ++
            "gain reasonably attributable to the partnership's depreciable property, resource property and inventory, " ++
            "and property dropped into it in the series."
          lean := [``WindUpPartnerships.Kind, ``WindUpPartnerships.proceeds,
            ``WindUpPartnerships.disposedFor88_2_1, ``WindUpPartnerships.baseCost,
            ``WindUpPartnerships.parentCost, ``WindUpPartnerships.Interest,
            ``WindUpPartnerships.Interest.valueA, ``WindUpPartnerships.Interest.excluded,
            ``WindUpPartnerships.Interest.bumpValue, ``WindUpPartnerships.Interest.bumpRoom,
            ``WindUpPartnerships.resource_nil, ``WindUpPartnerships.partnership_not_disposed,
            ``WindUpPartnerships.bumpValue_le, ``WindUpPartnerships.room_le, ``WindUpPartnerships.explain],
          uses := ["R32", "R101", "R137", "R141", "R158", "R241", "R356", "R456"] },
        { id := "R458", kind := .law, title := "Part XIII tax on rents, royalties and similar payments, and its exemptions", citation := "ITA 212(1)(d), (16)"
          statement := "A non-resident pays 25% (or the treaty rate) on rents, royalties and similar payments: for the use of " ++
            "property or rights in Canada, for know-how or services paid by reference to use, production, sales or " ++
            "profits (not services in selling property or negotiating a contract), for agreeing not to use them, and " ++
            "dependent on use of or production from Canadian property; but not on cultural copyright royalties, " ++
            "short-term railway rolling stock (only where the other country reciprocates), research cost-sharing, " ++
            "rent for property used outside Canada, arm's length payments deductible from a foreign business or for " ++
            "aircraft, or amounts within 212(5)."
          lean := [``RoyaltyWithholding.Kind, ``RoyaltyWithholding.Exclusion,
            ``RoyaltyWithholding.Kind.within, ``RoyaltyWithholding.Exclusion.applies,
            ``RoyaltyWithholding.taxable, ``RoyaltyWithholding.tax, ``RoyaltyWithholding.excluded_nil,
            ``RoyaltyWithholding.tax_le, ``RoyaltyWithholding.not_reciprocal, ``RoyaltyWithholding.explain],
          uses := ["R82", "R83", "R442", "R457"] },
        { id := "R459", kind := .law, title := "Reserves for extended warranties, food, drink and transportation, and reserves not allowed", citation := "ITA 20(1)(m.1), 20(6), (7)"
          statement := "A manufacturer selling arm's length extended warranties on its own (or a related corporation's) products " ++
            "may reserve for future goods and services up to the premium it paid a Canadian insurer for the later " ++
            "liability; reserves for undelivered food, drink and transportation are capped at the year's receipts for " ++
            "them; and 20(1)(m) allows no reserve for warranties, cash-method businesses, insurance (other than a " ++
            "non-life insurer's prescribed policy reserve) or reclamation obligations."
          lean := [``WarrantyReserves.Warranty, ``WarrantyReserves.Warranty.reserve,
            ``WarrantyReserves.foodOrTransportReserve, ``WarrantyReserves.Purpose, ``WarrantyReserves.allowed,
            ``WarrantyReserves.reserve_le_premium, ``WarrantyReserves.no_warranty_reserve,
            ``WarrantyReserves.food_le, ``WarrantyReserves.explain],
          uses := ["R78", "R167", "R249", "R458"] },
        { id := "R460", kind := .law, title := "The business limit of associated corporations: the Minister's allocation, and two years ending in one calendar year", citation := "ITA 125(4), (5)(a)"
          statement := "If associated CCPCs do not file the business limit agreement within 30 days of the Minister's notice, " ++
            "the Minister allocates among them the least of their stand-alone business limits; and a CCPC with two or " ++
            "more years ending in a calendar year, associated in them, is limited in each later one to its limit for " ++
            "the first."
          lean := [``BusinessLimitAllocation.allocationTotal, ``BusinessLimitAllocation.ministerAllocates,
            ``BusinessLimitAllocation.validAllocation, ``BusinessLimitAllocation.laterYearLimit,
            ``BusinessLimitAllocation.total_le_head, ``BusinessLimitAllocation.later_le,
            ``BusinessLimitAllocation.explain],
          uses := ["R72", "R73", "R459"] },
        { id := "R461", kind := .law, title := "The general rate income pool: foreign affiliate dividends, and the grind for losses carried back", citation := "ITA 89(1) \"general rate income pool\" E (b), B"
          statement := "A CCPC's general rate income pool grows by its 113(1)(a) deductions for foreign affiliate dividends less " ++
            "the foreign non-business-income tax on them, and, under a 93.4(3) election, its 113(1)(b) and (c) " ++
            "deductions on the high relevant tax factor amount less the 113(1)(c)(i)(A) amount; and it is ground by " ++
            "the general rate factor times the full rate taxable income of the three preceding years that the year's " ++
            "losses carried back eliminate."
          lean := [``GripRemnants.AffiliateDividend, ``GripRemnants.AffiliateDividend.addition,
            ``GripRemnants.foreignAddition, ``GripRemnants.generalRateFactorPercent,
            ``GripRemnants.carrybackGrind, ``GripRemnants.grip, ``GripRemnants.grind_le,
            ``GripRemnants.no_election, ``GripRemnants.explain],
          uses := ["R47", "R159", "R297", "R343", "R460"] },
        { id := "R462", kind := .law, title := "Prepaid scientific research: arm's length contract payments, and deferral to the year the work relates to", citation := "ITA 18(9)(d), (e)"
          statement := "An arm's length payment to a corporation, association or university for scientific research under " ++
            "37(1)(a)(ii) or (iii) is not a prepaid expense, so it counts in the year paid; any other research " ++
            "expenditure that 18(9)(a) defers is made, for section 37 and the investment tax credit, in the later " ++
            "year to which it relates."
          lean := [``PrepaidResearch.Payee, ``PrepaidResearch.Payment, ``PrepaidResearch.Payment.deferred,
            ``PrepaidResearch.Payment.madeNow, ``PrepaidResearch.Payment.madeLater,
            ``PrepaidResearch.arms_length_contract_now, ``PrepaidResearch.total_kept,
            ``PrepaidResearch.explain],
          uses := ["R80", "R166", "R461"] },
        { id := "R463", kind := .law, title := "Employee stock options disposed of, passed to non-arm's length persons, or held at death", citation := "ITA 7(1)(b), (c), (d), (e)"
          statement := "An employee selling option rights to an arm's length person has an employment benefit of the " ++
            "consideration less what it paid for them; where the rights pass to a non-arm's length person, the " ++
            "employee is taxed when that person acquires the securities (on their value less what was paid) or sells " ++
            "the rights at arm's length (on the consideration), or the successor is if the employee has died; and on " ++
            "death the employee is taxed on the rights' value then."
          lean := [``OptionDispositions.Recipient, ``OptionDispositions.Event, ``OptionDispositions.benefit,
            ``OptionDispositions.recipient, ``OptionDispositions.benefit_le_value,
            ``OptionDispositions.death_employee, ``OptionDispositions.explain],
          uses := ["R68", "R391", "R462"] },
        { id := "R464", kind := .law, title := "Dividend gross-up adjustments for securities lending and non-resident trust beneficiaries, and excessive designation elections for exempt shareholders", citation := "ITA 82(1)(a)(ii), (a.1)(ii), (e), 185.1(3), (4)"
          statement := "An individual's dividends to be grossed up are net of the securities lending compensation it paid that " ++
            "is deemed a dividend to the lender; a trust includes, without gross-up, dividends reasonably included in " ++
            "a non-resident beneficiary's income; and an election to treat an excessive eligible dividend designation " ++
            "as a separate dividend needs every recipient shareholder's concurrence (reopening their years if late), " ++
            "or, where all are tax-exempt, must be made within 30 months."
          lean := [``DividendAdjustments.netDividends, ``DividendAdjustments.trustSplit,
            ``DividendAdjustments.Election, ``DividendAdjustments.Election.valid,
            ``DividendAdjustments.Election.reassessShareholders, ``DividendAdjustments.net_le,
            ``DividendAdjustments.split_sum, ``DividendAdjustments.exempt_late,
            ``DividendAdjustments.explain],
          uses := ["R22", "R47", "R91", "R255", "R463"] },
        { id := "R465", kind := .law, title := "A non-resident corporation's rent: Part XIII or the 216 election, with branch tax", citation := "ITA 216(1), (4), (8); 123(1); 123.4(2); 124(1); 219(1)"
          statement := "A non-resident corporation paid rent on Canadian real property pays Part XIII tax of 25% of the gross " ++
            "rent unless it files a Part I return in time (two years, or six months after a 216(4) undertaking); it " ++
            "then pays Part I tax at 25% (38% less the general rate reduction, with no abatement) on the net income, " ++
            "with no deductions from income, and branch tax on that income less the Part I tax."
          lean := [``CorporateRentalElection.Facts, ``CorporateRentalElection.partXIII,
            ``CorporateRentalElection.timely, ``CorporateRentalElection.partI,
            ``CorporateRentalElection.branch, ``CorporateRentalElection.electedTax,
            ``CorporateRentalElection.tax, ``CorporateRentalElection.saving,
            ``CorporateRentalElection.explain, ``CorporateRentalElection.late_partXIII,
            ``CorporateRentalElection.partI_quarter, ``CorporateRentalElection.no_net_income,
            ``CorporateRentalElection.branch_le],
          uses := ["R44", "R83", "R178", "R464"] },
        { id := "R466", kind := .law, title := "Allocating a lump sum among property, services and a restrictive covenant", citation := "ITA 68"
          statement := "Where an amount is in part consideration for property, services or a restrictive covenant, the part " ++
            "reasonably regarded as for each is, whatever the contract says, the vendor's proceeds or receipts and " ++
            "the purchaser's cost or payment; a lump sum is split in proportion to fair market value and the parts " ++
            "add up to the price."
          lean := [``ConsiderationAllocation.Parts, ``ConsiderationAllocation.Parts.total,
            ``ConsiderationAllocation.allocate, ``ConsiderationAllocation.vendorProceeds,
            ``ConsiderationAllocation.purchaserCost, ``ConsiderationAllocation.buildingShift,
            ``ConsiderationAllocation.allocate_total, ``ConsiderationAllocation.symmetric,
            ``ConsiderationAllocation.contract_irrelevant, ``ConsiderationAllocation.explain],
          uses := ["R96", "R150", "R465"] },
        { id := "R467", kind := .law, title := "The income shortfall adjustment for a designated stub period accrual", citation := "ITA 34.3(1) to (3)"
          statement := "A corporation that designated an amount to reduce its stub period accrual of partnership income includes " ++
            "interest at the prescribed rate on the shortfall between the accrual it should have included (the lesser " ++
            "of the actual and the undesignated accrual) and what it did include, plus half of that interest beyond a " ++
            "safe band of 25% of the interest on the full accrual."
          lean := [``StubShortfall.Partnership, ``StubShortfall.Partnership.actual,
            ``StubShortfall.Partnership.adjustment, ``StubShortfall.Partnership.safe, ``StubShortfall.applies,
            ``StubShortfall.totalA, ``StubShortfall.totalB, ``StubShortfall.inclusion,
            ``StubShortfall.penalty, ``StubShortfall.explain, ``StubShortfall.no_designation,
            ``StubShortfall.penalty_nonneg, ``StubShortfall.inclusion_ge],
          uses := ["R146", "R466"] },
        { id := "R468", kind := .law, title := "Jointly owned or leased passenger vehicles, and fines and penalties", citation := "ITA 67.4, 67.41, 67.6"
          statement := "A joint owner or lessee of a passenger vehicle has the capital cost, interest and lease limits prorated " ++
            "by the value of its interest; and no deduction is made for a fine or penalty imposed under law, other " ++
            "than a prescribed one."
          lean := [``JointVehiclesAndFines.share, ``JointVehiclesAndFines.capitalCost,
            ``JointVehiclesAndFines.interest, ``JointVehiclesAndFines.leaseDeductible,
            ``JointVehiclesAndFines.Expense, ``JointVehiclesAndFines.Expense.deductible,
            ``JointVehiclesAndFines.deductible, ``JointVehiclesAndFines.explain,
            ``JointVehiclesAndFines.share_le, ``JointVehiclesAndFines.share_sole,
            ``JointVehiclesAndFines.joint_le, ``JointVehiclesAndFines.fines_le],
          uses := ["R97", "R467"] },
        { id := "R469", kind := .law, title := "Restricted farm losses on farmland a partnership disposes of", citation := "ITA 101"
          statement := "A member of a partnership that disposes of farmland deducts half of its restricted farm losses, not yet " ++
            "deducted, to the extent they came from the land's property taxes and interest, up to twice its taxable " ++
            "capital gain on the land, so never more than the gain."
          lean := [``PartnershipFarmland.Year, ``PartnershipFarmland.Year.eligible,
            ``PartnershipFarmland.capped, ``PartnershipFarmland.counted, ``PartnershipFarmland.deduction,
            ``PartnershipFarmland.explain, ``PartnershipFarmland.capped_le,
            ``PartnershipFarmland.deduction_le, ``PartnershipFarmland.deducted_nil],
          uses := ["R145", "R468"] },
        { id := "R470", kind := .law, title := "Acquisitions of control deemed and denied: amalgamations, share exchanges, conversions, new holding corporations, trusts and rights", citation := "ITA 256(7)(a)(i)(E), (a)(ii)(B), (b) to (j), 256(8)"
          statement := "Control of a predecessor is deemed acquired on an amalgamation by new controllers, and of each " ++
            "predecessor unless related, its shareholders would control the new corporation, or it is a merger of " ++
            "two; a share-for-share exchange, SIFT, partnership or trust conversion by two or more persons is an " ++
            "acquisition of control of the acquirer unless related, an affiliated majority holder exists, or one " ++
            "person would not control it; inserting a holding corporation under the same control, or a widely held " ++
            "one holding at least 95% of its value in the shares, is not; trusts' loss restriction events are, and " ++
            "changes of trustee are not; and a right acquired to avoid the loss rules is treated as exercised."
          lean := [``ControlAcquisition.butterflyException, ``ControlAcquisition.estateRedemptionException,
            ``ControlAcquisition.Predecessor, ``ControlAcquisition.Predecessor.iiiRaw,
            ``ControlAcquisition.mergerOfEquals, ``ControlAcquisition.amalgamation,
            ``ControlAcquisition.shareExchange, ``ControlAcquisition.Conversion,
            ``ControlAcquisition.Conversion.small, ``ControlAcquisition.conversion,
            ``ControlAcquisition.holdingInsertion, ``ControlAcquisition.PublicInsertion,
            ``ControlAcquisition.PublicInsertion.protected, ``ControlAcquisition.trustOfTrust,
            ``ControlAcquisition.siftWindUp, ``ControlAcquisition.trustEvent,
            ``ControlAcquisition.trusteeChange, ``ControlAcquisition.controlAcquired,
            ``ControlAcquisition.explain, ``ControlAcquisition.merger_of_two,
            ``ControlAcquisition.related_exchange, ``ControlAcquisition.rights_only_add,
            ``ControlAcquisition.public_needs_value],
          uses := ["R20", "R415", "R437", "R469"] },
        { id := "R471", kind := .law, title := "A limited partner's at-risk room after credits, farm losses and resource expenses, and a transferee's cost", citation := "ITA 96(2.1)(b)(ii) to (iv), (f), 96(2.3), 111(1)(e)(ii)"
          statement := "A limited partner's losses from business or property are deductible only up to its at-risk amount less " ++
            "the investment and clean economy credits, farming losses and resource expenses flowed out to it; the " ++
            "excess is a limited partnership loss (or, for a partner that is a partnership, cuts its share of the " ++
            "loss); carried-forward losses are deductible on the same reduced room; and a purchaser of an interest " ++
            "counts its cost at no more than the transferor's adjusted cost base."
          lean := [``AtRiskReductions.Period, ``AtRiskReductions.Period.room,
            ``AtRiskReductions.Period.deductible, ``AtRiskReductions.Period.limitedPartnershipLoss,
            ``AtRiskReductions.Period.partnershipShare, ``AtRiskReductions.Period.carryforwardDeduction,
            ``AtRiskReductions.transfereeCost, ``AtRiskReductions.explain, ``AtRiskReductions.split,
            ``AtRiskReductions.credits_reduce, ``AtRiskReductions.transferee_le,
            ``AtRiskReductions.partnership_no_lpl],
          uses := ["R101", "R470"] },
        { id := "R472", kind := .law, title := "Part XIII on timber royalties, patronage dividends and restrictive covenant amounts", citation := "ITA 212(1)(e), (g), (i)"
          statement := "A non-resident pays 25% (or a lower treaty rate) on timber royalties computed by the timber cut, on " ++
            "patronage dividends, and on restrictive covenant amounts that would be income if it were resident, other " ++
            "than amounts 214(15) deems interest."
          lean := [``OtherBusinessWithholding.Payment, ``OtherBusinessWithholding.Payment.amount,
            ``OtherBusinessWithholding.Payment.taxable, ``OtherBusinessWithholding.Payment.tax,
            ``OtherBusinessWithholding.explain, ``OtherBusinessWithholding.tax_le,
            ``OtherBusinessWithholding.lump_sum_timber, ``OtherBusinessWithholding.deemed_interest],
          uses := ["R82", "R150", "R471"] },
        { id := "R473", kind := .law, title := "Transfers to a partnership that benefit a related person, and eligible derivatives", citation := "ITA 97(2), 85(1)(e.2), 10.1(5), (6)"
          statement := "Where property rolled into a partnership is worth more than both the consideration and the elected " ++
            "amount, and part of the excess is a benefit the transferor meant to confer on a related person, that " ++
            "part is added to the proceeds and, through 97(2)(b), to the cost of the partnership interest; a taxpayer " ++
            "that marks its derivatives to market cannot roll an eligible derivative in at all."
          lean := [``PartnershipTransferBenefit.Facts, ``PartnershipTransferBenefit.available,
            ``PartnershipTransferBenefit.before, ``PartnershipTransferBenefit.excess,
            ``PartnershipTransferBenefit.addition, ``PartnershipTransferBenefit.proceeds,
            ``PartnershipTransferBenefit.interestCostChange, ``PartnershipTransferBenefit.explain,
            ``PartnershipTransferBenefit.proceeds_le, ``PartnershipTransferBenefit.derivative_at_value,
            ``PartnershipTransferBenefit.no_benefit],
          uses := ["R102", "R17", "R472"] },
        { id := "R474", kind := .law, title := "Designating which interest payments are thin capitalization dividends", citation := "ITA 214(16)(b), 214(17)(b)"
          statement := "A corporation whose interest to a non-resident is partly deemed a dividend by 214(16)(a) may designate " ++
            "which of the year's interest payments to that person are the dividends; interest payable when the " ++
            "non-resident assigns the debt is deemed paid to it just before."
          lean := [``InterestDividendDesignation.Status, ``InterestDividendDesignation.Payment,
            ``InterestDividendDesignation.Payment.counts, ``InterestDividendDesignation.Facts,
            ``InterestDividendDesignation.counted, ``InterestDividendDesignation.totalInterest,
            ``InterestDividendDesignation.dividend, ``InterestDividendDesignation.validDesignation,
            ``InterestDividendDesignation.parts, ``InterestDividendDesignation.tax,
            ``InterestDividendDesignation.ofThinCap, ``InterestDividendDesignation.explain,
            ``InterestDividendDesignation.dividend_le_deemed,
            ``InterestDividendDesignation.dividend_le_interest, ``InterestDividendDesignation.prorated_le,
            ``InterestDividendDesignation.on_interest_excluded],
          uses := ["R81", "R82", "R473"] },
        { id := "R475", kind := .law, title := "Recovering a bad debt on class 14.1 property", citation := "ITA 12(1)(i.1), 20(4.2), 39(11)"
          statement := "Half of an amount recovered on a debt deducted under 20(4.2) is split: the share the 20(4.2) deduction " ++
            "bears to it and the deemed allowable capital loss together is income, and the rest a taxable capital " ++
            "gain."
          lean := [``BadDebtRecovery.Facts, ``BadDebtRecovery.half, ``BadDebtRecovery.total,
            ``BadDebtRecovery.income, ``BadDebtRecovery.gain, ``BadDebtRecovery.ofDisposition,
            ``BadDebtRecovery.explain, ``BadDebtRecovery.income_le_half, ``BadDebtRecovery.income_add_gain,
            ``BadDebtRecovery.no_loss_all_income],
          uses := ["R430", "R425", "R77", "R474"] },
        { id := "R476", kind := .law, title := "The first-year CCA adjustment in full: A and A.1 by class and year, B.1, and the half-year exempt classes", citation := "ITR 1100(2), 1104(4), (4.01)"
          statement := "The UCC on which the year's capital cost allowance is computed is adjusted by A(B) + A.1(B.1) − 0.5(C): " ++
            "accelerated and reaccelerated investment incentive property and zero-emission property are enhanced by " ++
            "factors set by class and year, other additions bear the half-year rule unless their class is exempt, and " ++
            "dispositions over other additions reduce both enhanced amounts."
          lean := [``ReacceleratedIncentive.Property, ``ReacceleratedIncentive.Facts,
            ``ReacceleratedIncentive.zev, ``ReacceleratedIncentive.Property.conditions,
            ``ReacceleratedIncentive.aiip, ``ReacceleratedIncentive.riip, ``ReacceleratedIncentive.inD,
            ``ReacceleratedIncentive.inD1, ``ReacceleratedIncentive.halfYearExemptClass,
            ``ReacceleratedIncentive.inF, ``ReacceleratedIncentive.d, ``ReacceleratedIncentive.d1,
            ``ReacceleratedIncentive.fF, ``ReacceleratedIncentive.e, ``ReacceleratedIncentive.b,
            ``ReacceleratedIncentive.b1, ``ReacceleratedIncentive.c, ``ReacceleratedIncentive.aFactor,
            ``ReacceleratedIncentive.a1Factor, ``ReacceleratedIncentive.a, ``ReacceleratedIncentive.a1,
            ``ReacceleratedIncentive.adjusted, ``ReacceleratedIncentive.rate,
            ``ReacceleratedIncentive.maximum, ``ReacceleratedIncentive.explain, ``ReacceleratedIncentive.b_le,
            ``ReacceleratedIncentive.b1_le, ``ReacceleratedIncentive.maximum_le,
            ``ReacceleratedIncentive.general_half, ``ReacceleratedIncentive.related_used_not_riip],
          uses := ["R96", "R209", "R217", "R475"] },
        { id := "R477", kind := .law, title := "Passenger vehicles over the cost limit on acquisition from a related person, disposal and transfer", citation := "ITA 13(2), 13(7)(h), (i)(ii), 20(4), 20(16.1)(a), 85(1)(e.4); ITR 1100(2.5)"
          statement := "A Class 10.1 vehicle gives neither recapture nor a terminal loss, half a year's allowance in the year it " ++
            "is sold, no bad debt deduction on unpaid proceeds, and rolls into a related corporation only at its UCC; " ++
            "one bought from a related person costs at most that person's cost amount; and a zero-emission or " ++
            "immediately expensed vehicle over the limit credits its class with only the limited share of its " ++
            "proceeds."
          lean := [``VehicleDisposition.Facts, ``VehicleDisposition.limit, ``VehicleDisposition.class10_1,
            ``VehicleDisposition.prorated, ``VehicleDisposition.capitalCost, ``VehicleDisposition.cTerm,
            ``VehicleDisposition.credited, ``VehicleDisposition.excess, ``VehicleDisposition.recapture,
            ``VehicleDisposition.terminalLoss, ``VehicleDisposition.disposalYearCca,
            ``VehicleDisposition.badDebtAllowed, ``VehicleDisposition.transferElectedAmount,
            ``VehicleDisposition.transfereeCapitalCost, ``VehicleDisposition.explain,
            ``VehicleDisposition.class10_1_neutral, ``VehicleDisposition.credited_le,
            ``VehicleDisposition.related_le_value, ``VehicleDisposition.transferee_le],
          uses := ["R97", "R24", "R17", "R476"] },
        { id := "R478", kind := .law, title := "The transferor's cost kept on a related purchase below it, the acquisition-of-control bump, and terminal losses denied", citation := "ITA 13(7)(e)(iii), 13(7)(f), 20(16), (16.1)"
          statement := "Depreciable property bought from a related person for less than that person's cost keeps that cost, the " ++
            "difference deemed already allowed, so recapture follows it; property designated on an acquisition of " ++
            "control is reacquired at its cost plus half the gain; and a terminal loss is denied for vehicles over " ++
            "the limit, for a franchise replaced at the same place within 24 months, and for Class 14.1 while the " ++
            "business goes on."
          lean := [``CostStepAndTerminalLoss.capitalCost, ``CostStepAndTerminalLoss.deemedAllowed,
            ``CostStepAndTerminalLoss.uccAddition, ``CostStepAndTerminalLoss.laterRecapture,
            ``CostStepAndTerminalLoss.bumpedCapitalCost, ``CostStepAndTerminalLoss.ClassEnd,
            ``CostStepAndTerminalLoss.ClassEnd.denied, ``CostStepAndTerminalLoss.ClassEnd.terminalLoss,
            ``CostStepAndTerminalLoss.explain, ``CostStepAndTerminalLoss.step_down_ucc,
            ``CostStepAndTerminalLoss.goodwill_waits, ``CostStepAndTerminalLoss.bumped_ge],
          uses := ["R121", "R109", "R294", "R196", "R477"] },
        { id := "R479", kind := .law, title := "Transferring Part VI.1 tax to a related corporation: filing, the purpose rule, consideration and joint liability", citation := "ITA 191.3(1)(a), (b), (1.1), (2), (4), (6)"
          statement := "A corporation related throughout both years may take on another's Part VI.1 tax, earning the 110(1)(k) " ++
            "deduction, if the agreement is filed in form, on time, with both boards' resolutions and not later " ++
            "amended; none moves if they became related mainly for that; consideration passes at fair market value; " ++
            "and the transferee's payments discharge the transferor only once its own liability falls below the " ++
            "amount moved."
          lean := [``LiabilityTransfer.Facts, ``LiabilityTransfer.filed, ``LiabilityTransfer.transferred,
            ``LiabilityTransfer.transferorTaxAfter, ``LiabilityTransfer.transfereeDeduction,
            ``LiabilityTransfer.considerationGain, ``LiabilityTransfer.considerationCost,
            ``LiabilityTransfer.transferorOwing, ``LiabilityTransfer.explain,
            ``LiabilityTransfer.transferred_le, ``LiabilityTransfer.purpose_nil,
            ``LiabilityTransfer.owing_le],
          uses := ["R282", "R156", "R478"] },
        { id := "R480", kind := .law, title := "Resource property bought shortly before a loss restriction event", citation := "ITA 66(11.4), (11.5)"
          statement := "Canadian or foreign resource property that a taxpayer (other than a principal-business corporation), or " ++
            "its majority-interest partnership or trust, bought in the 12 months before a loss restriction event from " ++
            "outside its affiliated group is deemed, for the resource deductions, not acquired until the event, or, " ++
            "if sold before it, acquired just before the sale."
          lean := [``ResourceControlTiming.Property, ``ResourceControlTiming.Facts,
            ``ResourceControlTiming.periodStart, ``ResourceControlTiming.inPeriod,
            ``ResourceControlTiming.caught, ``ResourceControlTiming.Timing, ``ResourceControlTiming.timing,
            ``ResourceControlTiming.deferredCost, ``ResourceControlTiming.preEventCost,
            ``ResourceControlTiming.explain, ``ResourceControlTiming.principal_business_exempt,
            ``ResourceControlTiming.affiliate_exempt],
          uses := ["R208", "R169", "R20", "R479"] },
        { id := "R481", kind := .law, title := "Foreign exploration and development expenses incurred before 2001: the 66(4) deduction", citation := "ITA 66(4)"
          statement := "A taxpayer resident throughout the year deducts its undeducted pre-2001 foreign exploration and " ++
            "development expenses up to the greater of 10% of them, as claimed, and its foreign production and " ++
            "royalty income plus the net income from disposing of foreign resource property."
          lean := [``ForeignExplorationDeduction.Disposition, ``ForeignExplorationDeduction.Facts,
            ``ForeignExplorationDeduction.balance, ``ForeignExplorationDeduction.incomeBase,
            ``ForeignExplorationDeduction.limit, ``ForeignExplorationDeduction.deduction,
            ``ForeignExplorationDeduction.explain, ``ForeignExplorationDeduction.deduction_le,
            ``ForeignExplorationDeduction.no_income_tenth],
          uses := ["R207", "R335", "R480"] },
        { id := "R482", kind := .law, title := "Part VI capital tax on life insurers and authorized foreign banks, with Regulations 8600 and 8605", citation := "ITA 190.11(b), (c), 190.13(b)-(d), 190.14, 190.15(5), (6); ITR 8600, 8605"
          statement := "A resident life insurer's capital is A + B + 0.9C - 0.9D - E, and its taxable capital employed in Canada " ++
            "is its taxable capital, adjusted for its foreign insurance subsidiaries, in the proportion of its " ++
            "Canadian reserve liabilities to its total reserve liabilities plus theirs; a non-resident life insurer's " ++
            "is all of its branch capital, without reserves; an authorized foreign bank's capital is 10% of its " ++
            "risk-weighted assets plus its capital deductions."
          lean := [``InsurerAndForeignBankCapital.ReserveLiabilities,
            ``InsurerAndForeignBankCapital.ReserveLiabilities.total,
            ``InsurerAndForeignBankCapital.ForeignSubsidiary,
            ``InsurerAndForeignBankCapital.ForeignSubsidiary.qualifies,
            ``InsurerAndForeignBankCapital.ForeignSubsidiary.capital,
            ``InsurerAndForeignBankCapital.ForeignSubsidiary.invested, ``InsurerAndForeignBankCapital.added,
            ``InsurerAndForeignBankCapital.subtracted, ``InsurerAndForeignBankCapital.reserveAddition,
            ``InsurerAndForeignBankCapital.lifeProportion, ``InsurerAndForeignBankCapital.Kind,
            ``InsurerAndForeignBankCapital.Branch.partVICapital, ``InsurerAndForeignBankCapital.Kind.capital,
            ``InsurerAndForeignBankCapital.eligible, ``InsurerAndForeignBankCapital.investment,
            ``InsurerAndForeignBankCapital.taxableCapital, ``InsurerAndForeignBankCapital.Facts,
            ``InsurerAndForeignBankCapital.Facts.employedInCanada, ``InsurerAndForeignBankCapital.Facts.gross,
            ``InsurerAndForeignBankCapital.sameCalendarYear, ``InsurerAndForeignBankCapital.RelatedBy,
            ``InsurerAndForeignBankCapital.RelatedBy.related, ``InsurerAndForeignBankCapital.explain,
            ``InsurerAndForeignBankCapital.partVI_le_partI3, ``InsurerAndForeignBankCapital.added_subtracted,
            ``InsurerAndForeignBankCapital.nonqualifying_ignored, ``InsurerAndForeignBankCapital.taxable_le,
            ``InsurerAndForeignBankCapital.crown_not_related],
          uses := ["R231", "R375"] },
        { id := "R483", kind := .law, title := "The participating percentage of a share in a controlled foreign affiliate: 95(1) and Regulation 5904", citation := "ITA 95(1) \"participating percentage\"; ITR 5904"
          statement := "A share's participating percentage in a controlled foreign affiliate with more than $5,000 of foreign " ++
            "accrual property income is the taxpayer's equity percentage as if it owned only that share; where any " ++
            "corporation has more than one class or there is a cross-holding, each direct equity percentage in an " ++
            "affiliate follows the distribution entitlements of its classes (distributions and the expected " ++
            "distribution of the year's net surplus increase), or, when those are nil, the greater of its retained " ++
            "earnings and a quarter of its assets."
          lean := [``ParticipatingPercentage.ShareClass, ``ParticipatingPercentage.ShareClass.entitlement,
            ``ParticipatingPercentage.Corp, ``ParticipatingPercentage.Corp.totalEntitlement,
            ``ParticipatingPercentage.Corp.fallback, ``ParticipatingPercentage.Corp.entitlements,
            ``ParticipatingPercentage.Corp.prescribedDirect, ``ParticipatingPercentage.Corp.ordinaryDirect,
            ``ParticipatingPercentage.Holding, ``ParticipatingPercentage.Facts,
            ``ParticipatingPercentage.Facts.simple, ``ParticipatingPercentage.Facts.owned,
            ``ParticipatingPercentage.Facts.direct, ``ParticipatingPercentage.Facts.equity,
            ``ParticipatingPercentage.Facts.participating, ``ParticipatingPercentage.Facts.holding,
            ``ParticipatingPercentage.explain, ``ParticipatingPercentage.small_nil,
            ``ParticipatingPercentage.fallback_quarter, ``ParticipatingPercentage.no_arrears,
            ``ParticipatingPercentage.self_nil],
          uses := ["R173", "R292"] },
        { id := "R484", kind := .law, title := "Where a foreign affiliate carries on its active business, designated treaty countries, and deemed foreign oil and gas taxes", citation := "ITR 5906, 5907(11) to (11.2), 5910"
          statement := "A foreign affiliate carries on an active business in a foreign country only through a permanent " ++
            "establishment there (the treaty's meaning, or a fixed place of business, a dependent agent, a licence or " ++
            "substantial equipment), and in Canada only so far as Part I taxes it; its earnings are exempt only if it " ++
            "is resident in a designated treaty country; and on a foreign oil and gas business it is deemed to have " ++
            "paid the lesser of 25% of its earnings less its tax and its production tax amount."
          lean := [``AffiliateBusinessLocation.AgreementKind, ``AffiliateBusinessLocation.Agreement,
            ``AffiliateBusinessLocation.Agreement.designates, ``AffiliateBusinessLocation.Residence,
            ``AffiliateBusinessLocation.Residence.resident, ``AffiliateBusinessLocation.Place,
            ``AffiliateBusinessLocation.Place.permanentEstablishment, ``AffiliateBusinessLocation.Activity,
            ``AffiliateBusinessLocation.Activity.inTreatyCountry, ``AffiliateBusinessLocation.deemedRateBp,
            ``AffiliateBusinessLocation.Activity.deemedTax, ``AffiliateBusinessLocation.Activity.totalTax,
            ``AffiliateBusinessLocation.Facts, ``AffiliateBusinessLocation.Facts.residentInTreatyCountry,
            ``AffiliateBusinessLocation.Facts.toYear, ``AffiliateBusinessLocation.explain,
            ``AffiliateBusinessLocation.deemed_le_production, ``AffiliateBusinessLocation.no_pe_abroad,
            ``AffiliateBusinessLocation.subsidiary_alone, ``AffiliateBusinessLocation.no_agreement],
          uses := ["R232"] },
        { id := "R485", kind := .law, title := "Surplus entitlement percentage, surplus adjustments on share trades and acquisitions of control, and the tax-free surplus balance: Regulation 5905", citation := "ITR 5905(1), (5.2) to (5.7), (10) to (14)"
          statement := "A Canadian corporation's surplus entitlement percentage in an affiliate is its equity percentage (not " ++
            "through Canadian corporations) where there is one class everywhere and no cross-holding, and otherwise " ++
            "the share of the affiliate's net surplus its shares would receive; a change in it rescales the opening " ++
            "surplus accounts; the tax-free surplus balance is exempt surplus, qualifying hybrid surplus and the " ++
            "sheltered part of taxable surplus, net of deficits; and on an acquisition of control exempt surplus is " ++
            "reduced by the amount by which that balance and the shares' cost exceed their value."
          lean := [``SurplusEntitlement.Facts, ``SurplusEntitlement.Facts.simple,
            ``SurplusEntitlement.Facts.owned, ``SurplusEntitlement.Facts.direct,
            ``SurplusEntitlement.Facts.sep, ``SurplusEntitlement.scale, ``SurplusEntitlement.scaleNat,
            ``SurplusEntitlement.reprorate, ``SurplusEntitlement.surplus, ``SurplusEntitlement.deficit,
            ``SurplusEntitlement.amount57, ``SurplusEntitlement.exemptPart, ``SurplusEntitlement.hybridPart,
            ``SurplusEntitlement.taxableOffset, ``SurplusEntitlement.taxablePart,
            ``SurplusEntitlement.taxFreeSurplus, ``SurplusEntitlement.controlReduction,
            ``SurplusEntitlement.afterControl, ``SurplusEntitlement.bumpAmount, ``SurplusEntitlement.explain,
            ``SurplusEntitlement.same_percentage, ``SurplusEntitlement.no_deficits_exempt,
            ``SurplusEntitlement.taxable_le_uft, ``SurplusEntitlement.value_covers],
          uses := ["R232", "R292", "R483"] },
        { id := "R486", kind := .law, title := "Qualifying members and shareholders, designated corporations and partnerships, and related-group extensions: 95(2)(n) to (t), (v), (y), (z)", citation := "ITA 95(2)(n) to (t), (v), (y), (z)"
          statement := "A partnership member qualifies if it works in the business or holds 1% of the interests by value (10% " ++
            "with related persons); a shareholder qualifies with 1% and 10% of both the votes and the value; equity " ++
            "held through partnerships, non-discretionary trusts and holding corporations is looked through by value; " ++
            "a corporation or partnership more than half owned and controlled by the affiliate's group is designated; " ++
            "a related Canadian corporation's qualifying-interest affiliates and their partnerships count; and " ++
            "partnership FAPI already made active business income of another affiliate is excluded."
          lean := [``QualifyingParticipants.lookThrough, ``QualifyingParticipants.lookThroughChain,
            ``QualifyingParticipants.Membership, ``QualifyingParticipants.Membership.qualifying,
            ``QualifyingParticipants.Shareholding, ``QualifyingParticipants.Shareholding.qualifying,
            ``QualifyingParticipants.Corporation, ``QualifyingParticipants.Corporation.designated,
            ``QualifyingParticipants.Partnership, ``QualifyingParticipants.Partnership.designated,
            ``QualifyingParticipants.Relation, ``QualifyingParticipants.Relation.counts,
            ``QualifyingParticipants.deemedQualifyingAffiliate,
            ``QualifyingParticipants.deemedQualifyingPartnership,
            ``QualifyingParticipants.fapiThroughPartnership, ``QualifyingParticipants.explain,
            ``QualifyingParticipants.engaged_qualifies, ``QualifyingParticipants.majority_needed,
            ``QualifyingParticipants.right_only, ``QualifyingParticipants.through_le,
            ``QualifyingParticipants.lookThrough_le],
          uses := ["R183", "R292"] },
        { id := "R487", kind := .law, title := "Currency gains and losses within a foreign affiliate group, their hedges, and debts through partnerships: 95(2)(g), (g.01), (g.03)", citation := "ITA 95(2)(g), (g.01), (g.03)"
          statement := "For an affiliate with a qualifying interest (or control) throughout the year, currency gains and losses " ++
            "on debts with other qualifying-interest affiliates, on their redemptions and returns of capital, and on " ++
            "sales of their shares among them are nil, as are hedges of those sources up to the amount made nil, and " ++
            "the same applies to the affiliate's share of a partnership's debts."
          lean := [``IntraGroupCurrency.Source, ``IntraGroupCurrency.Source.intraGroup,
            ``IntraGroupCurrency.Item, ``IntraGroupCurrency.share, ``IntraGroupCurrency.Item.nilled,
            ``IntraGroupCurrency.Item.counted, ``IntraGroupCurrency.Item.hedgeCounted,
            ``IntraGroupCurrency.Facts, ``IntraGroupCurrency.Facts.net, ``IntraGroupCurrency.explain,
            ``IntraGroupCurrency.other_counts, ``IntraGroupCurrency.not_qualifying_counts,
            ``IntraGroupCurrency.intraGroup_nil],
          uses := ["R292"] },
        { id := "R488", kind := .law, title := "Debt trading income of a foreign affiliate, and regulated foreign businesses deemed carried on in Canada: 95(2)(j.1) to (l)", citation := "ITA 95(2)(j.1) to (l)"
          statement := "A foreign affiliate's income from a business whose principal purpose is trading or dealing in debts " ++
            "(other than local arm's length debts and trade receivables) is income from property unless it is a " ++
            "regulated financial business not conducted principally with non-arm's length persons; and an affiliate's " ++
            "foreign insurance business that a Canadian regulator would supervise, or a business that becomes an " ++
            "investment, non-qualifying, separate or debt trading business, is deemed carried on in Canada from that " ++
            "year."
          lean := [``AffiliateRegulatedBusiness.DebtBusiness,
            ``AffiliateRegulatedBusiness.DebtBusiness.regulated,
            ``AffiliateRegulatedBusiness.DebtBusiness.caught,
            ``AffiliateRegulatedBusiness.DebtBusiness.propertyIncome, ``AffiliateRegulatedBusiness.Status,
            ``AffiliateRegulatedBusiness.Status.j1Kind, ``AffiliateRegulatedBusiness.Status.kKind,
            ``AffiliateRegulatedBusiness.Business, ``AffiliateRegulatedBusiness.Business.j1,
            ``AffiliateRegulatedBusiness.Business.k, ``AffiliateRegulatedBusiness.Deemed,
            ``AffiliateRegulatedBusiness.Business.deemed, ``AffiliateRegulatedBusiness.explain,
            ``AffiliateRegulatedBusiness.regulated_not_caught,
            ``AffiliateRegulatedBusiness.investment_not_caught, ``AffiliateRegulatedBusiness.active_stays,
            ``AffiliateRegulatedBusiness.new_business_not_k],
          uses := ["R183", "R226"] },
        { id := "R489", kind := .law, title := "The surplus a 93(1) elected dividend comes from, and the accounts it reduces: Regulation 5902", citation := "ITR 5902(1), (2)(b), (5), (6)"
          statement := "A 93(1) elected dividend is treated as part of a whole dividend grossed up to the affiliate's net " ++
            "surplus (after lower-tier affiliates pay theirs up), ordered through exempt, hybrid and taxable surplus " ++
            "like any other; each account and underlying tax is then reduced by the elected dividend's part of it " ++
            "times the ratio of the receiver's surplus entitlement percentage to the affiliate's; the election is due " ++
            "with the return; and a deemed election's amount is the lesser of the gain and the shares' entitlement to " ++
            "net surplus."
          lean := [``ElectedDividend.ppm, ``ElectedDividend.Facts, ``ElectedDividend.Facts.denominator,
            ``ElectedDividend.Facts.whole, ``ElectedDividend.Facts.balances,
            ``ElectedDividend.Facts.electedParts, ``ElectedDividend.Facts.factor, ``ElectedDividend.adjust,
            ``ElectedDividend.Facts.hybridTax, ``ElectedDividend.Facts.taxableTax,
            ``ElectedDividend.Facts.after, ``ElectedDividend.deadline, ``ElectedDividend.deemedAmount,
            ``ElectedDividend.explain, ``ElectedDividend.whole_ge, ``ElectedDividend.full_factor,
            ``ElectedDividend.deemed_le_gain],
          uses := ["R181", "R221", "R232"] },
        { id := "R490", kind := .law, title := "Surplus on transfers within a Canadian group, designated liquidations, and exempt deficits pushed down: Regulation 5905(5), (7) to (7.4)", citation := "ITR 5905(5), (7) to (7.4)"
          statement := "When a Canadian corporation transfers shares of a foreign affiliate to a non-arm's length taxable " ++
            "Canadian corporation, the acquirer's opening surplus accounts are the disposer's and its own, each " ++
            "rescaled by the ratio of the surplus entitlement percentage it was computed at to the acquirer's " ++
            "percentage after; on a designated liquidation each shareholder affiliate is deemed to receive its share " ++
            "of the net surplus as dividends; and when shares of an affiliate pass out from under an affiliate with " ++
            "an exempt deficit, the acquired affiliate's exempt surplus is reduced by the deficit grossed up by the " ++
            "deficit affiliate's percentage (capped at its tax-free surplus balance and, with several acquired " ++
            "affiliates, the designation or the Minister's amount), the deficit is reduced accordingly, and " ++
            "subordinate affiliates holding the acquired affiliate add their share."
          lean := [``SurplusReorganizations.ppm, ``SurplusReorganizations.Accounts.add,
            ``SurplusReorganizations.Transfer, ``SurplusReorganizations.Transfer.opening,
            ``SurplusReorganizations.liquidationDividend, ``SurplusReorganizations.Acquired,
            ``SurplusReorganizations.Acquired.caught, ``SurplusReorganizations.Acquired.reduction,
            ``SurplusReorganizations.Facts, ``SurplusReorganizations.Facts.shortfall,
            ``SurplusReorganizations.Facts.effective, ``SurplusReorganizations.Facts.reductions,
            ``SurplusReorganizations.Facts.deficitRelief, ``SurplusReorganizations.Facts.subordinateAdditions,
            ``SurplusReorganizations.Facts.deficitAfter, ``SurplusReorganizations.explain,
            ``SurplusReorganizations.uncaught_nil, ``SurplusReorganizations.reduction_le_tfsb,
            ``SurplusReorganizations.liquidation_le],
          uses := ["R232", "R485"] },
        { id := "R491", kind := .law, title := "Surplus on foreign mergers and Canadian amalgamations, and cost base added when an exempt deficit is pushed down: Regulation 5905(3), (5.1), (7.5) to (7.7)", citation := "ITR 5905(3), (5.1), (7.5) to (7.7)"
          statement := "An affiliate formed by a foreign merger opens with its predecessors' surpluses net of their deficits and " ++
            "their underlying taxes totalled, each predecessor's amounts rescaled by the ratio of the corporation's " ++
            "surplus entitlement percentage in it to its percentage in the merged affiliate, with a deemed share " ++
            "trade for lower-tier affiliates; on an 87(1) amalgamation an affiliate's accounts in respect of the " ++
            "predecessors are combined the same way for the new corporation; and when an exempt deficit is pushed " ++
            "down under 5905(7.2), the direct holder and subordinate affiliates add the reduction times their surplus " ++
            "entitlement percentage to the cost base of each share, the 92(1.1)(a) amount being the prescribed amount " ++
            "for 93(3)(c)."
          lean := [``SurplusMergers.ppm, ``SurplusMergers.Part, ``SurplusMergers.Part.rescaled,
            ``SurplusMergers.Accounts.add, ``SurplusMergers.opening, ``SurplusMergers.deemedTrade,
            ``SurplusMergers.Share, ``SurplusMergers.Facts, ``SurplusMergers.Facts.applies,
            ``SurplusMergers.addition, ``SurplusMergers.Facts.directAdditions,
            ``SurplusMergers.Facts.subordinateAdditions, ``SurplusMergers.Paragraph,
            ``SurplusMergers.prescribedAmount, ``SurplusMergers.explain,
            ``SurplusMergers.single_same_percentage, ``SurplusMergers.addition_le,
            ``SurplusMergers.not_applies_nil, ``SurplusMergers.prescribed_a],
          uses := ["R232", "R485", "R490", "R329"] },
        { id := "R492", kind := .law, title := "Foreign affiliate shares held through partnerships: Regulation 5908", citation := "ITR 5908(1) to (14)"
          statement := "For the surplus rules, each member of a partnership (including through tiers) is deemed to own the " ++
            "partnership's affiliate shares in proportion to the fair market value of its interest, with changes in " ++
            "that number deemed dispositions and acquisitions; the partnership's cost amounts, tax-free surplus " ++
            "balances and pushed-down deficits are shared the same way; a partnership's disposition of affiliate " ++
            "shares can be elected under 93(1.2) with a prescribed amount capped at the taxable capital gain; and an " ++
            "affiliate's cost base of a partnership interest is its cost adjusted for its share of the partnership's " ++
            "earnings, losses, contributions, distributions and taxes."
          lean := [``AffiliatesThroughPartnerships.ppm, ``AffiliatesThroughPartnerships.share,
            ``AffiliatesThroughPartnerships.Tier, ``AffiliatesThroughPartnerships.deemedShares,
            ``AffiliatesThroughPartnerships.Change, ``AffiliatesThroughPartnerships.Change.disposed,
            ``AffiliatesThroughPartnerships.Change.acquired,
            ``AffiliatesThroughPartnerships.disposedToRelated, ``AffiliatesThroughPartnerships.costAmount,
            ``AffiliatesThroughPartnerships.tfsbPart, ``AffiliatesThroughPartnerships.Disposition,
            ``AffiliatesThroughPartnerships.Disposition.prescribed, ``AffiliatesThroughPartnerships.Interest,
            ``AffiliatesThroughPartnerships.Interest.acb, ``AffiliatesThroughPartnerships.PushDown,
            ``AffiliatesThroughPartnerships.PushDown.partnershipAddition,
            ``AffiliatesThroughPartnerships.PushDown.memberAmount,
            ``AffiliatesThroughPartnerships.PushDown.directAddition,
            ``AffiliatesThroughPartnerships.adjustmentShare, ``AffiliatesThroughPartnerships.incomeShare,
            ``AffiliatesThroughPartnerships.explain, ``AffiliatesThroughPartnerships.share_le,
            ``AffiliatesThroughPartnerships.prescribed_le_gain, ``AffiliatesThroughPartnerships.no_change,
            ``AffiliatesThroughPartnerships.whole_partnership],
          uses := ["R181", "R485", "R491"] },
        { id := "R493", kind := .law, title := "Prescribed buildings, machinery and equipment, and energy property for the investment tax credit: Regulation 4600", citation := "ITR 4600(1) to (3)"
          statement := "A prescribed building is a building or grain elevator on owned or leased land in Class 1, 3, 6, 20, 24 " ++
            "or 27, Class 8(c) to (e) or Class 10(g); prescribed machinery and equipment is other property in the " ++
            "listed classes and paragraphs (Class 8 other than rolling stock, Class 10(a) other than highway vehicles " ++
            "unless a heavy logging truck, Classes 21 to 53 as listed, Class 43.1(c) and 43.2(a), and property that " ++
            "would be in Class 10 but for Classes 28, 41, 41.1 and 41.2); and prescribed energy property is other " ++
            "property in Class 17(a.1)(i), 43.1, 43.2 or 48. Only prescribed property can be qualified property " ++
            "earning the Atlantic investment tax credit."
          lean := [``PrescribedInvestmentProperty.Placement, ``PrescribedInvestmentProperty.Placement.inClass,
            ``PrescribedInvestmentProperty.Placement.is, ``PrescribedInvestmentProperty.Property,
            ``PrescribedInvestmentProperty.Property.butForIs,
            ``PrescribedInvestmentProperty.Property.prescribedBuilding,
            ``PrescribedInvestmentProperty.Property.machinery, ``PrescribedInvestmentProperty.Property.energy,
            ``PrescribedInvestmentProperty.Property.prescribed, ``PrescribedInvestmentProperty.credit,
            ``PrescribedInvestmentProperty.explain, ``PrescribedInvestmentProperty.car_not_machinery,
            ``PrescribedInvestmentProperty.not_prescribed_nil,
            ``PrescribedInvestmentProperty.building_excludes_energy],
          uses := ["R206"] },
        { id := "R542", kind := .law, title := "A trust's gains that keep the capital gains deduction: 104(21.2)", citation := "ITA 104(21.2)"
          statement := "Where a personal trust designates its net taxable capital gains for a beneficiary under 104(21), the " ++
            "beneficiary is deemed, for 110.6 (and 3, 74.3, 111 and 120.4 as they apply for it), to have disposed of " ++
            "qualified small business corporation shares or qualified farm or fishing property, with taxable capital " ++
            "gains of A x B x F / (D x E) and A x B x C / (D x E): A the lesser of the trust's net 104(21) " ++
            "designations and its eligible taxable capital gains, B the beneficiary's designation, D the " ++
            "beneficiaries' total, and C and F the trust's 3(b) amounts from each kind of property, E their sum. " ++
            "Proven: nothing for a trust that is not a personal or 7(2) trust, no share gain without share " ++
            "dispositions, and, where A is within D, never more than was designated for the beneficiary."
          lean := [``EligibleGains.Beneficiary, ``EligibleGains.Facts, ``EligibleGains.amountA,
            ``EligibleGains.amountB, ``EligibleGains.amountD, ``EligibleGains.amountE,
            ``EligibleGains.portion, ``EligibleGains.farmGain, ``EligibleGains.sharesGain,
            ``EligibleGains.designatedEligible, ``EligibleGains.explain, ``EligibleGains.not_personal,
            ``EligibleGains.no_shares, ``EligibleGains.shares_le],
          uses := ["R91", "R19"] },
        { id := "R494", kind := .law, title := "Derivative forward agreements: 248(1), 12(1)(z.7), 20(1)(xx), 53(1)(s), (t), 53(2)(w), (x)", citation := "ITA 248(1) \"derivative forward agreement\"; 12(1)(z.7); 20(1)(xx); 53(1)(s), (t); 53(2)(w), (x)"
          statement := "An agreement over 180 days to buy or sell capital property at a price driven by something other than the " ++
            "property's own returns or a currency hedge (for a sale, as part of an arrangement removing most of the " ++
            "risk and reward) is a derivative forward agreement; the part of the gain on settlement attributable to " ++
            "that other underlying interest is income, the matching part of a loss is deductible but capped at the " ++
            "gains included until final settlement (and permanently if the deduction was a main reason for the " ++
            "agreement), and both adjust the property's adjusted cost base."
          lean := [``DerivativeForwards.Agreement, ``DerivativeForwards.Agreement.longTerm,
            ``DerivativeForwards.Agreement.conversion, ``DerivativeForwards.Agreement.isDfa,
            ``DerivativeForwards.Settlement, ``DerivativeForwards.Settlement.gain,
            ``DerivativeForwards.Settlement.loss, ``DerivativeForwards.Facts, ``DerivativeForwards.Facts.upTo,
            ``DerivativeForwards.Facts.inclusion, ``DerivativeForwards.Facts.a, ``DerivativeForwards.Facts.b,
            ``DerivativeForwards.Facts.deduction, ``DerivativeForwards.Facts.acbAdjustment,
            ``DerivativeForwards.explain, ``DerivativeForwards.short_not_dfa,
            ``DerivativeForwards.sale_needs_risk, ``DerivativeForwards.gain_le,
            ``DerivativeForwards.a_le_losses],
          uses := ["R8"] },
        { id := "R495", kind := .law, title := "Remaining business inclusions and deductions: 12(1)(d.2), (f), (r), (v), (x.1), (x.2); 20(1)(e.2), (g), (ii), (kk), (ll), (m.2), (m.3), (bb), (dd), (ee), (vv)", citation := "ITA 12(1)(d.2), (f), (r), (v), (x.1), (x.2); 20(1)(e.2), (g), (m.2), (m.3), (bb), (dd), (ee), (ii), (kk), (ll), (vv)"
          statement := "Business income includes insurance proceeds spent on repairing depreciable property, depreciation built " ++
            "into inventory cost (deducted the next year), an SR&ED pool whose reductions exceed its additions, fuel " ++
            "tax rebates grossed up tenfold less what reduced losses, and refunds of Crown charges; a reserve may be " ++
            "claimed for the unamortized premium on a re-opened bond issue (and brought back the next year); " ++
            "collateral life insurance premiums are deductible up to the net cost of pure insurance and the share " ++
            "relating to the debt; and a corporation's transfer and listing fees, investment counsel, site " ++
            "investigations, utility hook-ups, duties on non-depreciable property and repayments of included amounts " ++
            "are deductible."
          lean := [``IncomeAndDeductionItems.insuranceSpent, ``IncomeAndDeductionItems.negativePool,
            ``IncomeAndDeductionItems.FuelRebates, ``IncomeAndDeductionItems.FuelRebates.inclusion,
            ``IncomeAndDeductionItems.crownRebates, ``IncomeAndDeductionItems.Reopening,
            ``IncomeAndDeductionItems.Reopening.qualifies, ``IncomeAndDeductionItems.Reopening.reserve,
            ``IncomeAndDeductionItems.reserveNet, ``IncomeAndDeductionItems.Collateral,
            ``IncomeAndDeductionItems.Collateral.deduction, ``IncomeAndDeductionItems.Item,
            ``IncomeAndDeductionItems.Item.deductible, ``IncomeAndDeductionItems.deductions,
            ``IncomeAndDeductionItems.explain, ``IncomeAndDeductionItems.negative_pool_zero,
            ``IncomeAndDeductionItems.collateral_le_premiums, ``IncomeAndDeductionItems.reserve_le_premium,
            ``IncomeAndDeductionItems.duty_on_depreciable],
          uses := ["R166"] },
        { id := "R496", kind := .law, title := "Sales of a business to an employee ownership trust or a worker cooperative: 110.61, 110.62, 40(1.3), (1.4) and 248(1)", citation := "ITA 110.61, 110.62; 40(1.3), (1.4); 248(1) \"employee ownership trust\", \"qualifying business\", \"qualifying business transfer\", \"worker cooperative\", \"qualifying cooperative business\", \"qualifying cooperative conversion\", \"qualifying cooperative worker\""
          statement := "An individual who sells shares of an active business corporation after 2023 to an employee ownership " ++
            "trust or a worker cooperative, at arm's length and giving up control, may deduct a share of up to " ++
            "$10,000,000 of jointly elected gains (at the inclusion rate, less earlier claims), capped by the year's " ++
            "taxable gains on those shares net of allowable business investment losses, net investment expense and " ++
            "net capital losses used, if the shares were held by related persons and mostly active for 24 months, the " ++
            "business is not a professional corporation and the seller was actively engaged; a disqualifying event " ++
            "within 24 months undoes the deduction, and within the next eight years gives the buyer a gain of the " ++
            "elected amount; anti-avoidance and dividend-stripping rules deny it; and the reserve for unpaid proceeds " ++
            "runs over ten years."
          lean := [``EmployeeOwnershipExemption.ppm, ``EmployeeOwnershipExemption.limit,
            ``EmployeeOwnershipExemption.Trust, ``EmployeeOwnershipExemption.Trust.trusteesOk,
            ``EmployeeOwnershipExemption.Trust.qualifies, ``EmployeeOwnershipExemption.Cooperative,
            ``EmployeeOwnershipExemption.Cooperative.qualifies, ``EmployeeOwnershipExemption.Business,
            ``EmployeeOwnershipExemption.Business.qualifies, ``EmployeeOwnershipExemption.Buyer,
            ``EmployeeOwnershipExemption.Buyer.qualifies, ``EmployeeOwnershipExemption.Transfer,
            ``EmployeeOwnershipExemption.Transfer.qualifies,
            ``EmployeeOwnershipExemption.Transfer.tenYearReserve, ``EmployeeOwnershipExemption.Seller,
            ``EmployeeOwnershipExemption.Election, ``EmployeeOwnershipExemption.Election.valid,
            ``EmployeeOwnershipExemption.eligible, ``EmployeeOwnershipExemption.Denials,
            ``EmployeeOwnershipExemption.Denials.any, ``EmployeeOwnershipExemption.Year,
            ``EmployeeOwnershipExemption.Year.b, ``EmployeeOwnershipExemption.Year.d,
            ``EmployeeOwnershipExemption.Year.capA, ``EmployeeOwnershipExemption.Year.g,
            ``EmployeeOwnershipExemption.Year.capB, ``EmployeeOwnershipExemption.deduction,
            ``EmployeeOwnershipExemption.Consequence, ``EmployeeOwnershipExemption.consequence,
            ``EmployeeOwnershipExemption.explain, ``EmployeeOwnershipExemption.deduction_le_capB,
            ``EmployeeOwnershipExemption.denied_nil, ``EmployeeOwnershipExemption.over_limit_invalid,
            ``EmployeeOwnershipExemption.late_event_nothing],
          uses := ["R19", "R161"] },
        { id := "R497", kind := .law, title := "Corporate instalment bases: Regulation 5301", citation := "ITR 5301(1) to (10)"
          statement := "A corporation's first instalment base is last year's tax under Parts I, VI, VI.1 and XIII.1 annualized " ++
            "to 365 days (for a short year, at least the last full year's), and its second the first base of the year " ++
            "before; an amalgamated corporation starts from the total of its predecessors' bases; and on a wind-up " ++
            "into a parent or a section 85 transfer of substantially all the property to a related corporation the " ++
            "transferee takes on the transferor's bases for that year and, prorated by months, the next, though " ++
            "instalments already due are unaffected."
          lean := [``InstalmentBases.TaxYear, ``InstalmentBases.TaxYear.annualized,
            ``InstalmentBases.firstBase, ``InstalmentBases.secondBase, ``InstalmentBases.Predecessor,
            ``InstalmentBases.Predecessor.contribution, ``InstalmentBases.amalgamatedFirst,
            ``InstalmentBases.amalgamatedSecond, ``InstalmentBases.secondYearFirst,
            ``InstalmentBases.Absorbed, ``InstalmentBases.Bases, ``InstalmentBases.thisYear,
            ``InstalmentBases.nextYear, ``InstalmentBases.explain, ``InstalmentBases.full_year_same,
            ``InstalmentBases.short_year_ge, ``InstalmentBases.next_first_le],
          uses := ["R220"] },
        { id := "R498", kind := .law, title := "Permanent establishments: Regulations 400(2) and 8201", citation := "ITR 400(2); 8201"
          statement := "A permanent establishment is a fixed place of business, or failing one the principal place of business, " ++
            "together with each place where an employee or agent with general authority to contract or a stock of " ++
            "merchandise is established, each province or country where an insurer is registered, and each place " ++
            "where substantial machinery or equipment is used; independent agents, purchasing offices and " ++
            "subsidiaries do not of themselves make one. For provincial allocation, land owned in a province also " ++
            "counts for a corporation otherwise established in Canada, and failing all else the designated head " ++
            "office; for the Act's other uses, a treaty's meaning governs for a resident of the treaty country."
          lean := [``PermanentEstablishment.Place, ``PermanentEstablishment.Regime,
            ``PermanentEstablishment.Place.direct, ``PermanentEstablishment.Facts,
            ``PermanentEstablishment.Facts.anyFixed, ``PermanentEstablishment.Facts.basic,
            ``PermanentEstablishment.Facts.establishments, ``PermanentEstablishment.Facts.has,
            ``PermanentEstablishment.independent_agent_alone, ``PermanentEstablishment.treaty_governs,
            ``PermanentEstablishment.explain],
          uses := ["R278"] },
        { id := "R499", kind := .law, title := "Short-term, taxable and term preferred shares, and taxable RFI shares", citation := "ITA 248(1) \"short-term preferred share\", \"taxable preferred share\", \"term preferred share\", \"taxable RFI share\", \"grandfathered share\"; ITR 6201"
          statement := "A share issued after 1987 that its issuer or a specified person may have to redeem within five years, " ++
            "that is convertible within five years into such a share, that is guaranteed against loss by an outsider, " ++
            "or whose issuer's existence may end within five years, is a short-term preferred share; such a share, or " ++
            "one with a fixed, capped or floored preferred dividend or liquidation entitlement, a conversion into " ++
            "such a share or an outside guarantee, is a taxable preferred share. Agreements to buy at fair market " ++
            "value are disregarded, entitlements that track a plain share are not fixed, changes to the terms " ++
            "re-issue the share, and grandfathered, prescribed and distress shares are left out. A term preferred " ++
            "share is one its owner can retract or that is redeemable, guaranteed or convertible, or held by a " ++
            "controlling financial institution, unless Regulation 6201 prescribes it for a small portfolio holding of " ++
            "a listed class; a taxable RFI share is an older share with a fixed entitlement held outside those kinds."
          lean := [``PreferredShareDefinitions.june1982, ``PreferredShareDefinitions.june1987,
            ``PreferredShareDefinitions.dec1987, ``PreferredShareDefinitions.after,
            ``PreferredShareDefinitions.fiveYears, ``PreferredShareDefinitions.withinFive,
            ``PreferredShareDefinitions.latest, ``PreferredShareDefinitions.Price,
            ``PreferredShareDefinitions.Obligation, ``PreferredShareDefinitions.Conversion,
            ``PreferredShareDefinitions.Conversion.other, ``PreferredShareDefinitions.Guarantee,
            ``PreferredShareDefinitions.Entitlement, ``PreferredShareDefinitions.Share,
            ``PreferredShareDefinitions.Share.distressAt, ``PreferredShareDefinitions.taxableDisregarded,
            ``PreferredShareDefinitions.Share.taxableIssue,
            ``PreferredShareDefinitions.Share.taxableGrandfathered,
            ``PreferredShareDefinitions.Entitlement.caught, ``PreferredShareDefinitions.Share.taxableTerms,
            ``PreferredShareDefinitions.Share.paragraphB, ``PreferredShareDefinitions.Share.shortIssue,
            ``PreferredShareDefinitions.Share.shortGrandfathered,
            ``PreferredShareDefinitions.Share.shortDisregarded, ``PreferredShareDefinitions.Share.shortA,
            ``PreferredShareDefinitions.Share.shortB, ``PreferredShareDefinitions.Share.shortE,
            ``PreferredShareDefinitions.Share.shortF, ``PreferredShareDefinitions.Share.shortH,
            ``PreferredShareDefinitions.Share.shortTerm, ``PreferredShareDefinitions.Share.taxable,
            ``PreferredShareDefinitions.Holder, ``PreferredShareDefinitions.pct5,
            ``PreferredShareDefinitions.pct10, ``PreferredShareDefinitions.prescribedTerm,
            ``PreferredShareDefinitions.prescribedRfi, ``PreferredShareDefinitions.Share.termA,
            ``PreferredShareDefinitions.termPreferred, ``PreferredShareDefinitions.taxableRfi,
            ``PreferredShareDefinitions.short_term_taxable, ``PreferredShareDefinitions.distress_not_taxable,
            ``PreferredShareDefinitions.prescribed_not_short,
            ``PreferredShareDefinitions.fair_value_disregarded, ``PreferredShareDefinitions.explain],
          uses := ["R156", "R157", "R142", "R261"] },
        { id := "R500", kind := .law, title := "What is a disposition, and the cost amount of a property", citation := "ITA 248(1) \"disposition\", \"cost amount\""
          statement := "A disposition includes anything giving proceeds, the redemption or cancellation of a share or debt, the " ++
            "settlement of a right, a share's conversion on an amalgamation, an option's expiry, a bare trust ceasing " ++
            "to act as agent, transfers to and from trusts, and capital payments from a trust; it excludes transfers " ++
            "without a change in beneficial ownership (other than to one's own trust, from a trust to a beneficiary, " ++
            "or between trusts for the same beneficiaries), qualifying trust-to-trust wind-ups, payments out of a " ++
            "trust's income or on unit trust units that are not reduced, security transfers, a corporation's issue of " ++
            "its own shares or debt, and cancellations of shares between merging corporations for no consideration. " ++
            "The cost amount of a property is its share of the class's undepreciated capital cost, its adjusted cost " ++
            "base, its inventory value, its amortized cost or tax basis, the amount receivable on a right, nil for " ++
            "policy loans and environmental trust interests, or its undeducted cost."
          lean := [``DispositionAndCostAmount.Route, ``DispositionAndCostAmount.TrustRollover,
            ``DispositionAndCostAmount.TrustRollover.applies, ``DispositionAndCostAmount.Transfer,
            ``DispositionAndCostAmount.Transfer.disposition, ``DispositionAndCostAmount.TrustPayment,
            ``DispositionAndCostAmount.TrustPayment.disposed, ``DispositionAndCostAmount.MergerKind,
            ``DispositionAndCostAmount.MergerCancellation,
            ``DispositionAndCostAmount.MergerCancellation.excluded, ``DispositionAndCostAmount.Event,
            ``DispositionAndCostAmount.Event.disposition, ``DispositionAndCostAmount.Holding,
            ``DispositionAndCostAmount.costAmount, ``DispositionAndCostAmount.issue_not_disposition,
            ``DispositionAndCostAmount.no_change_other, ``DispositionAndCostAmount.disposed_le,
            ``DispositionAndCostAmount.depreciable_le, ``DispositionAndCostAmount.explain],
          uses := ["R8", "R96", "R147", "R148", "R243"] },
        { id := "R501", kind := .law, title := "Dividend rental arrangements, DRA shares, synthetic equity arrangements and specified hedging transactions", citation := "ITA 248(1) \"dividend rental arrangement\", \"DRA share\", \"synthetic equity arrangement\", \"specified hedging transaction\", \"fully collateralized arrangement\"; 260(6.2)"
          statement := "A dividend rental arrangement, which denies the 112(1) deduction under 112(2.3), is one entered into " ++
            "mainly to receive a dividend while someone else bears the share's risk, one under which a corporation " ++
            "owes dividend compensation, a specified hedging transaction on a DRA share, or any other synthetic " ++
            "equity arrangement on one. A DRA share is one the person owns, gets 260(5.1), 104(19) or 82(2) dividends " ++
            "on, or could deduct dividends on. A synthetic equity arrangement eliminates all or substantially all of " ++
            "the person's risk and opportunity on the share through it or connected persons who knew, other than an " ++
            "offsetting short position and a control acquisition; a specified hedging transaction is a registered " ++
            "dealer's hedge that does so on its own and on which 260(6)(a) would allow a deduction, and 260(6.2) lets " ++
            "the dealer deduct its compensation up to the dividends identified as non-deductible. A securities loan " ++
            "is fully collateralized with collateral of at least 95%."
          lean := [``DividendRentalArrangements.Share, ``DividendRentalArrangements.Share.isDra,
            ``DividendRentalArrangements.Party, ``DividendRentalArrangements.Arrangement,
            ``DividendRentalArrangements.Arrangement.knowing,
            ``DividendRentalArrangements.Arrangement.syntheticEquity,
            ``DividendRentalArrangements.Arrangement.specifiedHedging, ``DividendRentalArrangements.Facts,
            ``DividendRentalArrangements.Facts.paragraphA, ``DividendRentalArrangements.Facts.hedged,
            ``DividendRentalArrangements.Facts.synthetic, ``DividendRentalArrangements.Facts.rental,
            ``DividendRentalArrangements.dealerDeduction, ``DividendRentalArrangements.fullyCollateralized,
            ``DividendRentalArrangements.not_dra_no_hedge, ``DividendRentalArrangements.offset_not_synthetic,
            ``DividendRentalArrangements.deduction_le, ``DividendRentalArrangements.explain],
          uses := ["R142", "R255", "R419"] },
        { id := "R502", kind := .law, title := "Which resource expense an expense is: exploration, development and oil and gas property expenses", citation := "ITA 66(15) \"Canadian resource property\", \"foreign resource property\", \"principal-business corporation\"; 66.1(6) \"Canadian exploration expense\", \"specified purpose\", oil sands mine development expenses; 66.2(5) \"Canadian development expense\"; 66.4(5) \"Canadian oil and gas property expense\""
          statement := "Exploration for oil, gas and minerals, bringing an oil or gas accumulation into production, renewable " ++
            "and conservation expenses, and wells that discover a new reservoir (until 2018), are abandoned, go 24 " ++
            "months without producing or are certified, are Canadian exploration expenses; mineral exploration counts " ++
            "only beyond the revenue it brings before a new mine produces and not for a producing mine. Bringing a " ++
            "new mine into production is exploration until March 20, 2013, then (unless grandfathered until 2017) " ++
            "phases out to development by 2018, and oil sands mines likewise by 2016. Other wells, recompletions, " ++
            "mine shafts after production and mineral property costs are development expenses; oil and gas rights, " ++
            "wells and royalties are oil and gas property expenses. The kinds of Canadian resource property are " ++
            "classified, and a principal-business corporation is one whose principal business is in the listed " ++
            "resource, processing and clean energy activities."
          lean := [``ResourceExpenseKinds.onOrBefore, ``ResourceExpenseKinds.Right,
            ``ResourceExpenseKinds.Property, ``ResourceExpenseKinds.Holding, ``ResourceExpenseKinds.Paragraph,
            ``ResourceExpenseKinds.Holding.paragraph, ``ResourceExpenseKinds.Holding.canadian,
            ``ResourceExpenseKinds.Holding.foreign, ``ResourceExpenseKinds.Well,
            ``ResourceExpenseKinds.MineStart, ``ResourceExpenseKinds.MineStart.grandfathered,
            ``ResourceExpenseKinds.Activity, ``ResourceExpenseKinds.Expense, ``ResourceExpenseKinds.Split,
            ``ResourceExpenseKinds.Split.total, ``ResourceExpenseKinds.phaseOut, ``ResourceExpenseKinds.g4Pct,
            ``ResourceExpenseKinds.oilSandsPct, ``ResourceExpenseKinds.splitPct,
            ``ResourceExpenseKinds.Well.exploration, ``ResourceExpenseKinds.Expense.classify,
            ``ResourceExpenseKinds.Expense.kinds, ``ResourceExpenseKinds.Line,
            ``ResourceExpenseKinds.Line.listed, ``ResourceExpenseKinds.principalBusiness,
            ``ResourceExpenseKinds.total_split, ``ResourceExpenseKinds.trust_interest_not_property,
            ``ResourceExpenseKinds.excluded_nothing, ``ResourceExpenseKinds.explain],
          uses := ["R169", "R335", "R308"] },
        { id := "R503", kind := .law, title := "The mineral exploration tax credits and the pre-production mining credit", citation := "ITA 127(9) \"investment tax credit\" (a.2), (a.21), (a.3), \"flow-through mining expenditure\", \"flow-through critical mineral mining expenditure\", \"critical mineral\", \"pre-production mining expenditure\", \"specified percentage\" (j), (k)"
          statement := "An individual (not a trust) earns a 15% investment tax credit on surface mineral exploration expenses " ++
            "renounced to it under flow-through share agreements made from April 2025 to March 2027 (for expenses " ++
            "incurred before 2028), and 30% on those primarily targeting the listed critical minerals under " ++
            "agreements from April 8, 2022 to March 31, 2027 with an engineer's or geoscientist's certification, an " ++
            "expense counting for only one, and neither for trenching, test pits or preliminary sampling. A taxable " ++
            "Canadian corporation earned 10% on its own exploration and new mine development for diamond, base and " ++
            "precious metal deposits, phased out after 2012 and 2013, unless renounced to it by others than a " ++
            "wholly-owned subsidiary."
          lean := [``MiningExplorationCredits.onOrBefore, ``MiningExplorationCredits.between,
            ``MiningExplorationCredits.Mineral, ``MiningExplorationCredits.Mineral.critical,
            ``MiningExplorationCredits.FlowThrough, ``MiningExplorationCredits.FlowThrough.base,
            ``MiningExplorationCredits.FlowThrough.mining, ``MiningExplorationCredits.FlowThrough.critical,
            ``MiningExplorationCredits.FlowThrough.credit, ``MiningExplorationCredits.individualCredit,
            ``MiningExplorationCredits.Part, ``MiningExplorationCredits.PreProduction,
            ``MiningExplorationCredits.PreProduction.qualifies,
            ``MiningExplorationCredits.PreProduction.percent, ``MiningExplorationCredits.PreProduction.credit,
            ``MiningExplorationCredits.corporateCredit, ``MiningExplorationCredits.credit_le,
            ``MiningExplorationCredits.trust_nothing, ``MiningExplorationCredits.late_nothing,
            ``MiningExplorationCredits.explain],
          uses := ["R206", "R308", "R502"] },
        { id := "R504", kind := .law, title := "Canadian and foreign ordinary income, exempt dealer compensation payments and the hybrid mismatch amount", citation := "ITA 18.4(1)"
          statement := "Canadian ordinary income for a payment is what a taxpayer includes for it (less what section 112 or 113 " ++
            "deducts and what is specifically sheltered), a partnership's inclusion times its Canadian members' share " ++
            "less their dividend deductions, or a controlled foreign affiliate's foreign accrual property income for " ++
            "it times the participating percentage. Foreign ordinary income is what is included in income subject to " ++
            "a foreign income tax (not a withholding, CFC or minimum tax regime), nil at a nil rate, less foreign " ++
            "hybrid rule inclusions, specific shelters, the share refunded, and the share untaxed by reason of a rate " ++
            "below the top rate on financial instrument income. A dealer compensation payment from a regulated " ++
            "foreign trading affiliate with a local market presence and arm's length clients, not structured, is " ++
            "exempt."
          lean := [``HybridDefinitions.ppm, ``HybridDefinitions.Direct, ``HybridDefinitions.Direct.amount,
            ``HybridDefinitions.Partnership, ``HybridDefinitions.Partnership.amount,
            ``HybridDefinitions.ThroughFapi, ``HybridDefinitions.ThroughFapi.amount,
            ``HybridDefinitions.Foreign, ``HybridDefinitions.Foreign.a, ``HybridDefinitions.Foreign.e,
            ``HybridDefinitions.Foreign.f, ``HybridDefinitions.Foreign.amount,
            ``HybridDefinitions.DealerPayment, ``HybridDefinitions.DealerPayment.exempt,
            ``HybridDefinitions.Arrangement, ``HybridDefinitions.hybridMismatchAmount,
            ``HybridDefinitions.direct_le, ``HybridDefinitions.nil_rate_nothing,
            ``HybridDefinitions.excluded_regime_nothing, ``HybridDefinitions.structured_not_exempt,
            ``HybridDefinitions.explain],
          uses := ["R186", "R297"] },
        { id := "R505", kind := .law, title := "Adjusted taxable income, specified pre-regime losses and exempt interest and financing expenses", citation := "ITA 18.2(1) \"adjusted taxable income\", \"specified pre-regime loss\", \"exempt interest and financing expenses\""
          statement := "Adjusted taxable income, the base for the EIFEL limit, is taxable income less the non-capital loss and " ++
            "unused loss claims, plus interest and financing expenses, capital cost allowance and resource " ++
            "deductions, terminal losses, partnership shares of them, the Part VI.1 and trust deductions, for each " ++
            "loss carried forward the claim times the share of the loss year's loss that came from net interest and " ++
            "depreciation, 25% of claims of elected pre-2022 losses, and other add-backs, less interest and financing " ++
            "revenues, recapture, resource inclusions, foreign tax credits grossed up (100/28 for a corporation's " ++
            "non-business credit), and income exempt or funded by public-private partnership borrowings, whose " ++
            "interest is itself exempt."
          lean := [``AdjustedTaxableIncome.ppm, ``AdjustedTaxableIncome.LossClaim,
            ``AdjustedTaxableIncome.LossClaim.preRegime, ``AdjustedTaxableIncome.LossClaim.h,
            ``AdjustedTaxableIncome.LossClaim.i, ``AdjustedTaxableIncome.PartnershipShare,
            ``AdjustedTaxableIncome.PartnershipShare.addBack,
            ``AdjustedTaxableIncome.PartnershipShare.recaptureShare, ``AdjustedTaxableIncome.Taxpayer,
            ``AdjustedTaxableIncome.Taxpayer.creditGrossUp, ``AdjustedTaxableIncome.Facts,
            ``AdjustedTaxableIncome.Facts.a, ``AdjustedTaxableIncome.Facts.b, ``AdjustedTaxableIncome.Facts.c,
            ``AdjustedTaxableIncome.Facts.ati, ``AdjustedTaxableIncome.Borrowing,
            ``AdjustedTaxableIncome.Borrowing.exempt, ``AdjustedTaxableIncome.pre_regime_no_h,
            ``AdjustedTaxableIncome.h_le_claim, ``AdjustedTaxableIncome.ati_plain,
            ``AdjustedTaxableIncome.explain],
          uses := ["R144", "R298", "R165"] },
        { id := "R506", kind := .law, title := "Aggregate and foreign investment income, and foreign tax credits in non-eligible RDTOH", citation := "ITA 129(4) \"aggregate investment income\", \"eligible portion\", \"foreign investment income\", \"non-eligible refundable dividend tax on hand\" (a); 248(1) \"relevant factor\""
          statement := "Aggregate investment income is the eligible portion of taxable capital gains less allowable capital " ++
            "losses and the net capital loss deduction, plus income from property (with a specified investment " ++
            "business in Canada and without exempt income or deductible dividends), less losses from property; " ++
            "foreign investment income is the same with Canadian-source amounts nil, no net capital loss deduction " ++
            "and no specified investment business. For a CCPC throughout the year or a substantive CCPC at any time " ++
            "in it, paragraph (a) of non-eligible refundable dividend tax on hand is the least of 30 2/3% of " ++
            "aggregate investment income less the 126(1) credit in excess of 8% of foreign investment income, 30 2/3% " ++
            "of taxable income over the small business amount, 100/38 2/3 of the 126(1) credit and the 126(2) credit " ++
            "times the relevant factor, and Part I tax."
          lean := [``ForeignInvestmentIncome.Kind, ``ForeignInvestmentIncome.Item,
            ``ForeignInvestmentIncome.Item.counted, ``ForeignInvestmentIncome.total,
            ``ForeignInvestmentIncome.formula, ``ForeignInvestmentIncome.aggregateInvestmentIncome,
            ``ForeignInvestmentIncome.foreignInvestmentIncome, ``ForeignInvestmentIncome.relevantFactorTimes,
            ``ForeignInvestmentIncome.Facts, ``ForeignInvestmentIncome.Facts.aii,
            ``ForeignInvestmentIncome.Facts.fii, ``ForeignInvestmentIncome.Facts.i,
            ``ForeignInvestmentIncome.Facts.ii, ``ForeignInvestmentIncome.Facts.eligible,
            ``ForeignInvestmentIncome.Facts.paragraphA, ``ForeignInvestmentIncome.no_credits,
            ``ForeignInvestmentIncome.fii_no_canadian, ``ForeignInvestmentIncome.not_eligible_nil,
            ``ForeignInvestmentIncome.paragraphA_le_tax, ``ForeignInvestmentIncome.explain],
          uses := ["R45", "R174"] },
        { id := "R507", kind := .law, title := "Excluded interest, lease financing amounts and the remaining EIFEL definitions", citation := "ITA 18.2(1) \"excluded interest\", \"excluded lease\", \"fixed interest commercial trust\", \"lease financing amount\", \"public sector authority\", \"special purpose loss corporation\""
          statement := "Interest or a lease financing amount between taxable Canadian corporations (or partnerships of them) " ++
            "that are eligible group entities, on a debt owed or lease between them throughout, is excluded interest, " ++
            "left out of both parties' interest and financing expenses and revenues, if they elect jointly by the " ++
            "earliest filing-due date and, where the payee is a financial institution group entity, the payer is one " ++
            "too or a special purpose loss corporation. A lease financing amount is the interest part of each payment " ++
            "on a notional loan of the property's value at the prescribed rate, compounded semi-annually, payments " ++
            "going first to interest; an excluded lease (a 16.1(1) election, a term of a year or less, property worth " ++
            "$25,000 or less, or exempt property) has none."
          lean := [``ExcludedInterest.semiAnnualRate, ``ExcludedInterest.Lease, ``ExcludedInterest.Loan,
            ``ExcludedInterest.step, ``ExcludedInterest.amortize, ``ExcludedInterest.Lease.financingAmounts,
            ``ExcludedInterest.Lease.excluded, ``ExcludedInterest.Lease.counted,
            ``ExcludedInterest.LossCorporation, ``ExcludedInterest.LossCorporation.special,
            ``ExcludedInterest.fixedInterestCommercialTrust, ``ExcludedInterest.Body,
            ``ExcludedInterest.Body.publicSectorAuthority, ``ExcludedInterest.Party,
            ``ExcludedInterest.Party.qualifies, ``ExcludedInterest.Payment,
            ``ExcludedInterest.Payment.financialOk, ``ExcludedInterest.Payment.electionOnTime,
            ``ExcludedInterest.Payment.excluded, ``ExcludedInterest.Payment.removed,
            ``ExcludedInterest.excluded_lease_nil, ``ExcludedInterest.step_le_payment,
            ``ExcludedInterest.no_election_not_excluded, ``ExcludedInterest.removed_le,
            ``ExcludedInterest.explain],
          uses := ["R144", "R298"] },
        { id := "R508", kind := .law, title := "Specified persons or partnerships, specified purchasers, and antecedent and designated acquired corporations", citation := "ITA 95(1) \"antecedent corporation\", \"designated acquired corporation\", \"exempt trust\", \"specified person or partnership\", \"specified predecessor corporation\", \"specified purchaser\"; 95(2.6)"
          statement := "A specified person or partnership in respect of a taxpayer is the taxpayer, a related resident person, a " ++
            "specified predecessor (an antecedent corporation, wound up or amalgamated into it under 88(1) or 87(11), " ++
            "or any amalgamation predecessor, repeated) of the taxpayer or of a specified person, a foreign affiliate " ++
            "of the taxpayer, of a related person or predecessor or of a specified partnership, or a partnership with " ++
            "a specified member, but never a designated acquired corporation, an antecedent bought at arm's length; " ++
            "95(2.6) deems the relationships to go back to when each came into existence. A specified purchaser is " ++
            "the taxpayer, a related resident, a foreign affiliate, a non-exempt trust with a beneficiary, a " ++
            "partnership with a member, or an entity related to, any of them; an exempt trust has at least 150 " ++
            "beneficiaries with $500 or more of fixed interests and no more than 10% held by specified purchasers."
          lean := [``SpecifiedPersons.Kind, ``SpecifiedPersons.Entity, ``SpecifiedPersons.LinkKind,
            ``SpecifiedPersons.Link, ``SpecifiedPersons.Acquisition, ``SpecifiedPersons.World,
            ``SpecifiedPersons.World.ids, ``SpecifiedPersons.World.kindOf,
            ``SpecifiedPersons.World.isPartnership, ``SpecifiedPersons.World.resident,
            ``SpecifiedPersons.World.nal, ``SpecifiedPersons.closure, ``SpecifiedPersons.World.edges,
            ``SpecifiedPersons.World.predecessors, ``SpecifiedPersons.World.antecedents,
            ``SpecifiedPersons.World.specifiedPredecessors, ``SpecifiedPersons.World.designatedAcquired,
            ``SpecifiedPersons.Spp, ``SpecifiedPersons.Spp.all, ``SpecifiedPersons.World.sppRound,
            ``SpecifiedPersons.World.sppIter, ``SpecifiedPersons.World.specifiedPersons,
            ``SpecifiedPersons.World.isSpecifiedPerson, ``SpecifiedPersons.World.deemedSince,
            ``SpecifiedPersons.Sp, ``SpecifiedPersons.World.spRound, ``SpecifiedPersons.World.spIter,
            ``SpecifiedPersons.World.specifiedPurchasers, ``SpecifiedPersons.Trust,
            ``SpecifiedPersons.exemptTrust, ``SpecifiedPersons.taxpayer_specified,
            ``SpecifiedPersons.taxpayer_purchaser, ``SpecifiedPersons.no_links_no_predecessors,
            ``SpecifiedPersons.explain],
          uses := ["R173", "R238", "R483"] },
        { id := "R509", kind := .law, title := "Accelerated and reaccelerated Canadian development and oil and gas property expenses", citation := "ITA 66.2(5) \"accelerated Canadian development expense\", \"reaccelerated Canadian development expense\"; 66.4(5) \"accelerated\" and \"reaccelerated Canadian oil and gas property expense\""
          statement := "A Canadian development or oil and gas property expense is accelerated if incurred after November 20, " ++
            "2018 and before 2025, and reaccelerated if incurred after 2024 and before 2034, unless the taxpayer has " ++
            "it as a successor or it is the cost of a resource property bought from a non-arm's length person; a " ++
            "development expense renounced to it must come under an agreement made after the start of the period, and " ++
            "one deemed incurred on December 31, 2033 by the look-back rule is not reaccelerated. The bonus rate " ++
            "halves for expenses incurred after 2023 (accelerated) and after 2029 (reaccelerated)."
          lean := [``AcceleratedExpenses.Pool, ``AcceleratedExpenses.Expense, ``AcceleratedExpenses.before,
            ``AcceleratedExpenses.Expense.base, ``AcceleratedExpenses.Expense.agreementFrom,
            ``AcceleratedExpenses.Expense.accelerated, ``AcceleratedExpenses.Expense.reaccelerated,
            ``AcceleratedExpenses.pair, ``AcceleratedExpenses.acceleratedPair,
            ``AcceleratedExpenses.reacceleratedPair, ``AcceleratedExpenses.apply,
            ``AcceleratedExpenses.successor_neither, ``AcceleratedExpenses.not_both,
            ``AcceleratedExpenses.explain],
          uses := ["R169", "R502"] },
        { id := "R510", kind := .law, title := "Resource activities and partnerships in manufacturing and processing profits", citation := "Income Tax Regulations 5203, 5204"
          statement := "A corporation with resource activities takes off its adjusted business income the excess of its net " ++
            "resource income (resource profits, section 59 inclusions over section 64 deductions, less section 65 " ++
            "deductions and the specified percentage of resource profits not in Canadian resource profits or earned " ++
            "depletion base) over its net resource adjustment, and refund interest, and off its costs of capital and " ++
            "labour the parts used in resource activities. A partnership member's cost of capital and labour, and " ++
            "their manufacturing and processing parts, add its share (by income or loss) of the partnership's; " ++
            "partnership property's gross cost is its capital cost once available for use, or a majority-interest " ++
            "partner's gross cost."
          lean := [``ManufacturingAdjustments.Resource, ``ManufacturingAdjustments.Resource.has,
            ``ManufacturingAdjustments.Resource.netIncome, ``ManufacturingAdjustments.Resource.netAdjustment,
            ``ManufacturingAdjustments.Resource.adjustedBusinessIncome, ``ManufacturingAdjustments.Costs,
            ``ManufacturingAdjustments.Member, ``ManufacturingAdjustments.Member.share,
            ``ManufacturingAdjustments.Member.costOfCapital, ``ManufacturingAdjustments.Member.costOfLabour,
            ``ManufacturingAdjustments.Member.qualifiedCapital,
            ``ManufacturingAdjustments.Member.qualifiedLabour, ``ManufacturingAdjustments.Member.mpCapital,
            ``ManufacturingAdjustments.Member.mpLabour, ``ManufacturingAdjustments.grossCost,
            ``ManufacturingAdjustments.resourceFacts, ``ManufacturingAdjustments.memberFacts,
            ``ManufacturingAdjustments.no_resource_same, ``ManufacturingAdjustments.abi_le,
            ``ManufacturingAdjustments.mp_capital_le, ``ManufacturingAdjustments.member_capital_same,
            ``ManufacturingAdjustments.explain],
          uses := ["R168"] },
        { id := "R511", kind := .law, title := "What the capital cost allowance classes leave out, leaseholds, additions, and non-residential buildings", citation := "Income Tax Regulations 1100(1)(a.1), (a.2), 1102(1) to (5.1), (19) to (20.1), (23) to (25), 1104(2)"
          statement := "No class includes property whose cost is otherwise deductible, inventory, property not acquired to earn " ++
            "income, section 37 property, art and antiques above set costs (other than Canadian works or rollovers), " ++
            "18(1)(l) property, linefill, a partner's interest in partnership property, or land. A leasehold interest " ++
            "is a building if the tenant built, added to or substantially altered it, or bought it after 1975 from a " ++
            "tenant who did; otherwise it is a leasehold interest. An addition to property that would now be in " ++
            "another class joins that class. A new non-residential building in its own class earns an extra 6% if 90% " ++
            "of its floor space is manufacturing, or 2% if 90% is non-residential; an addition to a building not in " ++
            "its own class counts as a separate building, tested with the building."
          lean := [``PropertyInClasses.Art, ``PropertyInClasses.Art.caught, ``PropertyInClasses.Reason,
            ``PropertyInClasses.Property, ``PropertyInClasses.Property.reasons,
            ``PropertyInClasses.Property.inClass, ``PropertyInClasses.LeaseholdOrigin,
            ``PropertyInClasses.LeaseholdTreatment, ``PropertyInClasses.leasehold,
            ``PropertyInClasses.additionClass, ``PropertyInClasses.nonArmsLengthFor1102_14,
            ``PropertyInClasses.nonArmsLengthForIncentives, ``PropertyInClasses.Building,
            ``PropertyInClasses.Building.eligible, ``PropertyInClasses.ratePct,
            ``PropertyInClasses.Building.additionalAllowance, ``PropertyInClasses.Addition,
            ``PropertyInClasses.Addition.separateBuilding, ``PropertyInClasses.Addition.additionalAllowance,
            ``PropertyInClasses.costDate, ``PropertyInClasses.land_out, ``PropertyInClasses.canadian_work_in,
            ``PropertyInClasses.built_is_building, ``PropertyInClasses.no_allowance_shared,
            ``PropertyInClasses.rate_le, ``PropertyInClasses.explain],
          uses := ["R96", "R236"] },
        { id := "R512", kind := .law, title := "Elections to change a property's capital cost allowance class", citation := "Income Tax Regulations 1103"
          statement := "A taxpayer may elect to put all its Classes 2 to 12 property of a business into Class 1, Classes 19 and " ++
            "21 into Class 8, Class 20 into Class 1, 3 or 6, Class 7 property into Class 35, and a property out of " ++
            "Class 44 or Classes 54 to 56; on replacing a property with one of another class in the same year, where " ++
            "each would have been in the other's class, it may elect to dispose of the old property from the new " ++
            "class. Pooled office equipment returns to its class at the start of the fifth year after the first year " ++
            "of use. An election must be made by the return's deadline, and applies from that year on."
          lean := [``ClassElections.Election, ``ClassElections.class1Eligible,
            ``ClassElections.Election.apply, ``ClassElections.Made, ``ClassElections.Made.valid,
            ``ClassElections.Made.effective, ``ClassElections.classIn, ``ClassElections.Replacement,
            ``ClassElections.Replacement.applies, ``ClassElections.Replacement.disposedFrom,
            ``ClassElections.officePoolTransferred, ``ClassElections.class1_from_8,
            ``ClassElections.late_not_effective, ``ClassElections.not_elected_same, ``ClassElections.explain],
          uses := ["R96", "R236", "R511"] },
        { id := "R513", kind := .law, title := "Qualified property for the Atlantic investment tax credit", citation := "ITA 127(9) \"qualified property\"; Income Tax Regulations 4609, 4610"
          statement := "Qualified property is a new prescribed building, machinery and equipment, or (after March 28, 2012) " ++
            "energy generation and conservation property, to be used in Canada (with the offshore region) primarily " ++
            "in manufacturing or processing, farming or fishing, logging, storing grain or harvesting peat, or to " ++
            "produce electricity or steam for such use by the taxpayer or a related person in the Atlantic region, or " ++
            "leased for such use by a leasing, manufacturing or dealing corporation (any lessor for a building). In " ++
            "the Atlantic provinces, the Gaspé Peninsula and the offshore region it earns a 10% credit."
          lean := [``QualifiedProperty.Purpose, ``QualifiedProperty.Purpose.qualifying,
            ``QualifiedProperty.Lessor, ``QualifiedProperty.Use, ``QualifiedProperty.Acquisition,
            ``QualifiedProperty.after, ``QualifiedProperty.Acquisition.prescribed,
            ``QualifiedProperty.Acquisition.useOk, ``QualifiedProperty.Acquisition.qualified,
            ``QualifiedProperty.Acquisition.credit, ``QualifiedProperty.used_not_qualified,
            ``QualifiedProperty.credit_le, ``QualifiedProperty.unprescribed_not_qualified,
            ``QualifiedProperty.explain],
          uses := ["R206", "R493"] },
        { id := "R514", kind := .law, title := "What is a flow-through share: the prescribed share and right tests", citation := "ITA 66(15) \"flow-through share\"; Income Tax Regulations 6202.1"
          statement := "A flow-through share is a share, or a right to acquire one, of a principal-business corporation issued " ++
            "under a written agreement to incur and renounce, within 24 months, exploration or development expenses " ++
            "at least equal to the consideration (not paid in rolled-over property), unless it is prescribed: a share " ++
            "with a fixed, capped or floored preferred dividend or liquidation entitlement, convertible into anything " ++
            "but unprescribed shares or rights, with an obligation to reduce its capital or return the consideration, " ++
            "a guarantee against loss, an expected redemption, return or change within five years, a price set more " ++
            "than 60 days after the agreement, financing from the issuer, or a planned exchange for a prescribed " ++
            "share; a right also if it leads to a prescribed share. Excluded obligations and fair market value resale " ++
            "agreements do not count."
          lean := [``FlowThroughShareDefinition.Entitlement, ``FlowThroughShareDefinition.Entitlement.caught,
            ``FlowThroughShareDefinition.Conversion, ``FlowThroughShareDefinition.Terms,
            ``FlowThroughShareDefinition.Issue, ``FlowThroughShareDefinition.Issue.caught,
            ``FlowThroughShareDefinition.Terms.conversionCaught, ``FlowThroughShareDefinition.prescribedShare,
            ``FlowThroughShareDefinition.prescribedRight, ``FlowThroughShareDefinition.Security,
            ``FlowThroughShareDefinition.Agreement, ``FlowThroughShareDefinition.Agreement.prescribed,
            ``FlowThroughShareDefinition.Agreement.flowThrough,
            ``FlowThroughShareDefinition.prescribed_not_flow_through,
            ``FlowThroughShareDefinition.multiple_not_caught,
            ``FlowThroughShareDefinition.financed_prescribed, ``FlowThroughShareDefinition.explain],
          uses := ["R170", "R308", "R502"] },
        { id := "R515", kind := .law, title := "What is a Canadian film or video production", citation := "Income Tax Regulations 1106"
          statement := "A Canadian film or video production is a certified production, not excluded, of a prescribed taxable " ++
            "Canadian corporation that is a treaty co-production or has a Canadian producer, at least six points for " ++
            "Canadian key creative personnel (two each for director and screenwriter, one each for two lead " ++
            "performers and four other positions; for animation, one each for six positions, the writer and " ++
            "storyboard together, and three kinds of animation work in Canada), the director or screenwriter and a " ++
            "lead (for animation, the director, lead voice and key animation), and at least 75% of service and " ++
            "post-production costs paid to Canadians or in Canada; a documentary short of points only for unoccupied " ++
            "positions qualifies if every occupied one is Canadian. News, sports, reality, advertising and similar " ++
            "productions, and those without Canadian copyright or showing, are excluded."
          lean := [``CanadianProduction.Position, ``CanadianProduction.pts, ``CanadianProduction.screenwriter,
            ``CanadianProduction.LiveAction, ``CanadianProduction.LiveAction.points,
            ``CanadianProduction.LiveAction.keyPositions, ``CanadianProduction.LiveAction.allOccupiedCanadian,
            ``CanadianProduction.Animation, ``CanadianProduction.b2n, ``CanadianProduction.Animation.points,
            ``CanadianProduction.Animation.keyPositions, ``CanadianProduction.Kind,
            ``CanadianProduction.Kind.points, ``CanadianProduction.Kind.keyPositions,
            ``CanadianProduction.Kind.enoughPoints, ``CanadianProduction.Genre,
            ``CanadianProduction.Genre.excluded, ``CanadianProduction.Corporation,
            ``CanadianProduction.Corporation.prescribed, ``CanadianProduction.Production,
            ``CanadianProduction.Production.excluded, ``CanadianProduction.Production.costTests,
            ``CanadianProduction.Production.canadian, ``CanadianProduction.excluded_not_canadian,
            ``CanadianProduction.live_points_le, ``CanadianProduction.sports_excluded,
            ``CanadianProduction.explain],
          uses := ["R199", "R394"] },
        { id := "R516", kind := .law, title := "Exempt property and the other specified leasing property rules; 16.1 prescribed property", citation := "Income Tax Regulations 1100(1.13)-(1.2), 8200"
          statement := "Office and computer equipment (each piece costing at most $1,000,000), residential furnishings, cars, " ++
            "vans and pick-ups, highway trucks and trailers, buildings (other than sale-leasebacks from exempt " ++
            "persons and public authorities), mooring space and railway cars are exempt from the specified leasing " ++
            "property rules, unless more than $1,000,000 of property is leased to an exempt person, a government or a " ++
            "non-resident outside a taxable Canadian business. A lease is for more than a year if the lessee and " ++
            "related persons have leased the property for more than a year or the lessor knew they would; split " ++
            "leases are deemed over the thresholds; a leasing corporation may elect out of the exemptions. Acquirers, " ++
            "replacements, breakdowns, additions and renegotiations are dealt with. For a 16.1 election, exempt " ++
            "property (other than heavy freight equipment and railway cars leased before February 3, 1990), leases of " ++
            "at most $25,000 of non-exempt tangible property, and intangibles are prescribed."
          lean := [``ExemptLeasingProperty.Kind, ``ExemptLeasingProperty.Item,
            ``ExemptLeasingProperty.Item.exemptKind, ``ExemptLeasingProperty.Lessee,
            ``ExemptLeasingProperty.Lessee.taxIndifferent, ``ExemptLeasingProperty.Lease,
            ``ExemptLeasingProperty.Lease.value, ``ExemptLeasingProperty.Lease.overMillion,
            ``ExemptLeasingProperty.Lease.exempt, ``ExemptLeasingProperty.Lease.nonExemptTangible,
            ``ExemptLeasingProperty.Lease.overThreshold, ``ExemptLeasingProperty.Lease.longTerm,
            ``ExemptLeasingProperty.Lease.specified, ``ExemptLeasingProperty.continues,
            ``ExemptLeasingProperty.Notional, ``ExemptLeasingProperty.replacement,
            ``ExemptLeasingProperty.withBreakdowns, ``ExemptLeasingProperty.addition,
            ``ExemptLeasingProperty.Lease.renegotiated, ``ExemptLeasingProperty.Lease.grandfathered,
            ``ExemptLeasingProperty.Lease.prescribed16_1, ``ExemptLeasingProperty.other_never_exempt,
            ``ExemptLeasingProperty.election_not_exempt, ``ExemptLeasingProperty.intangible_prescribed,
            ``ExemptLeasingProperty.exempt_not_specified, ``ExemptLeasingProperty.explain],
          uses := ["R211", "R258"] },
        { id := "R517", kind := .law, title := "Shares outside the dividend test for the capital gains deduction", citation := "Income Tax Regulations 6205"
          statement := "The 110.6(8) and (9) denial for gains owing to withheld dividends does not reach prescribed shares: " ++
            "shares with open dividend and liquidation entitlements, no conversion except into prescribed shares, no " ++
            "redemption or retraction rights (other than in a controlling shareholders' agreement or an arm's length " ++
            "employee share plan), no obligation to reduce paid-up capital or return the consideration, no protective " ++
            "undertaking and no expected change; freeze shares issued to let growth accrue to such shares held by the " ++
            "family or employees; and mutual fund corporation shares, unless their value comes from connected " ++
            "corporations. Amalgamation shares keep their status and changed terms mean a new issue."
          lean := [``PrescribedShares.Entitlement, ``PrescribedShares.Entitlement.ok,
            ``PrescribedShares.Conversion, ``PrescribedShares.Right,
            ``PrescribedShares.Right.ignoredByAgreement, ``PrescribedShares.Right.counts,
            ``PrescribedShares.Terms, ``PrescribedShares.Terms.prescribed, ``PrescribedShares.Owner,
            ``PrescribedShares.allowed, ``PrescribedShares.Freeze, ``PrescribedShares.Freeze.prescribed,
            ``PrescribedShares.Share, ``PrescribedShares.Share.prescribed,
            ``PrescribedShares.amalgamationShare, ``PrescribedShares.dividendTestApplies,
            ``PrescribedShares.fixed_dividend_not_by_terms, ``PrescribedShares.prescribed_escapes,
            ``PrescribedShares.conversion_ignored, ``PrescribedShares.explain],
          uses := ["R161"] },
        { id := "R518", kind := .law, title := "Deemed interest on a pertinent loan or indebtedness", citation := "ITA 17.1(1)-(3); Income Tax Regulations 4301(b.1)"
          statement := "A Canadian corporation (or qualifying Canadian partnership) owed a pertinent loan or indebtedness by a " ++
            "non-resident corporation is outside section 17 and includes the greater of interest at the 17.1 " ++
            "prescribed rate (the Treasury bill mean, to two decimals, plus 4%) and the interest on the Canadian " ++
            "group's borrowings that funded it, less the interest already included. Nothing is included on a " ++
            "212.3(11) loan for 180 days after a foreign parent acquires control, and a loan whose inclusion a treaty " ++
            "would reduce is not pertinent."
          lean := [``PertinentLoans.rateBp, ``PertinentLoans.Period, ``PertinentLoans.graceDays,
            ``PertinentLoans.Funding, ``PertinentLoans.Facts, ``PertinentLoans.Facts.applies,
            ``PertinentLoans.Facts.section17Applies, ``PertinentLoans.Facts.counted,
            ``PertinentLoans.Facts.prescribedInterest, ``PertinentLoans.Facts.fundingInterest,
            ``PertinentLoans.Facts.a, ``PertinentLoans.Facts.inclusion, ``PertinentLoans.treaty_nil,
            ``PertinentLoans.inclusion_le_a, ``PertinentLoans.displaces_17, ``PertinentLoans.explain],
          uses := ["R98", "R171", "R172", "R424"] },
        { id := "R519", kind := .law, title := "Selling or ceasing a business: receivables, inventory and a proprietor's fiscal period", citation := "ITA 22, 23, 25"
          statement := "A vendor selling substantially all of a business's property, receivables included, to a purchaser who " ++
            "will carry it on may elect jointly with the purchaser: the vendor deducts the face value of the " ++
            "receivables (not those written off) less their price, the purchaser includes the same amount, may " ++
            "reserve for and write off the receivables (not those already written off), and includes recoveries of " ++
            "the vendor's write-offs. Inventory sold on or after ceasing a business is sold in the course of it. A " ++
            "proprietor who disposes of a business may elect, if resident and not on the alternative method, to keep " ++
            "its fiscal period, without 13(8)."
          lean := [``CeasingBusiness.Debt, ``CeasingBusiness.Sale, ``CeasingBusiness.Sale.applies,
            ``CeasingBusiness.Sale.face, ``CeasingBusiness.Sale.vendorDeduction,
            ``CeasingBusiness.Sale.purchaserInclusion, ``CeasingBusiness.Sale.purchaserMayDeduct,
            ``CeasingBusiness.Sale.recoveryIncome, ``CeasingBusiness.inventoryIncome,
            ``CeasingBusiness.Proprietor, ``CeasingBusiness.Proprietor.extended,
            ``CeasingBusiness.Proprietor.fiscalEnd, ``CeasingBusiness.Proprietor.section13_8,
            ``CeasingBusiness.no_election_nil, ``CeasingBusiness.symmetric,
            ``CeasingBusiness.written_off_not_again, ``CeasingBusiness.nonresident_not_extended,
            ``CeasingBusiness.explain],
          uses := ["R77", "R143"] },
        { id := "R520", kind := .law, title := "Insurance agents' unearned commissions and prospectors' shares", citation := "ITA 32, 35"
          statement := "An insurance agent or broker reserves for unearned commissions on non-life policies, not under 20(1)(m), " ++
            "but at the lesser of the unexpired part of each commission (by days of the policy after the year) and " ++
            "what 20(1)(m) would allow, and includes last year's reserve. A prospector, or a grubstaker who financed " ++
            "one, receiving shares for a mining property includes nothing on receipt and has a nil cost for them; an " ++
            "individual or a partnership not made up of taxable Canadian corporations includes, when it disposes of " ++
            "the shares (first in, first out), the lesser of their value when received and when disposed of."
          lean := [``AgentsAndProspectors.Commission, ``AgentsAndProspectors.Commission.counts,
            ``AgentsAndProspectors.Commission.unexpired, ``AgentsAndProspectors.reserve,
            ``AgentsAndProspectors.net, ``AgentsAndProspectors.Recipient,
            ``AgentsAndProspectors.Recipient.includesOnDisposition, ``AgentsAndProspectors.Lot,
            ``AgentsAndProspectors.dispose, ``AgentsAndProspectors.inclusion,
            ``AgentsAndProspectors.shareCostForProperty, ``AgentsAndProspectors.propertyCostForShare,
            ``AgentsAndProspectors.life_excluded, ``AgentsAndProspectors.reserve_le_20m,
            ``AgentsAndProspectors.corporation_nil, ``AgentsAndProspectors.explain],
          uses := ["R78", "R169"] },
        { id := "R521", kind := .law, title := "Deemed interest on prescribed debt obligations", citation := "ITA 12(9); Income Tax Regulations 7000"
          statement := "A holder of a zero-coupon or stripped debt, a debt with rising interest (other than a government step-up " ++
            "bond with fixed, non-falling rates) or a debt with contingent interest is deemed to accrue interest each " ++
            "year: for zero-coupon and stripped debt, at the greatest compound rate, over every maturity, surrender " ++
            "or retraction circumstance, that makes the present value of the payments equal the cost; for rising " ++
            "interest, the greater of the year's maximum interest and the compound amount (or, with fixed non-falling " ++
            "rates, the compound amount); and for contingent interest, the maximum that could be payable. Bonuses and " ++
            "premiums are interest; foreseeable conversions continue the first interest."
          lean := [``PrescribedDebtAccrual.Payment, ``PrescribedDebtAccrual.discount,
            ``PrescribedDebtAccrual.presentValue, ``PrescribedDebtAccrual.solve,
            ``PrescribedDebtAccrual.rateFor, ``PrescribedDebtAccrual.bestRate,
            ``PrescribedDebtAccrual.accrual, ``PrescribedDebtAccrual.Kind,
            ``PrescribedDebtAccrual.Kind.prescribed, ``PrescribedDebtAccrual.Obligation,
            ``PrescribedDebtAccrual.Obligation.prescribed, ``PrescribedDebtAccrual.Obligation.rate,
            ``PrescribedDebtAccrual.Obligation.schedule, ``PrescribedDebtAccrual.Obligation.deemed,
            ``PrescribedDebtAccrual.indexed_nil, ``PrescribedDebtAccrual.ordinary_nil,
            ``PrescribedDebtAccrual.rising_at_least_max, ``PrescribedDebtAccrual.explain],
          uses := ["R305"] },
        { id := "R522", kind := .law, title := "Investment corporations and cooperative corporations", citation := "ITA 130, 136"
          statement := "A Canadian public corporation holding at least 80% securities and cash, earning at least 95% of its " ++
            "income from them, 85% of its revenue in Canada and at most 25% from interest, with no more than 10% in " ++
            "one issuer, no 25% holder, and distributing 85% of 2/3 of its ordinary income and its net intercorporate " ++
            "dividends, is an investment corporation: it deducts 20% of its taxable income over its taxed capital " ++
            "gains and uses the mutual fund corporation rules of 131. A cooperative corporation (patronage payments, " ++
            "one member one vote, 90% qualifying members and shares) is not a private corporation except for a listed " ++
            "set of provisions, the small business deduction among them."
          lean := [``SpecialCorporations.Investment, ``SpecialCorporations.Investment.taxedCapitalGains,
            ``SpecialCorporations.Investment.ordinaryIncome,
            ``SpecialCorporations.Investment.requiredDistribution, ``SpecialCorporations.Investment.qualifies,
            ``SpecialCorporations.Investment.deduction, ``SpecialCorporations.Investment.mutualFundRules,
            ``SpecialCorporations.Purpose, ``SpecialCorporations.Cooperative,
            ``SpecialCorporations.Cooperative.isCooperative, ``SpecialCorporations.privateProvisions,
            ``SpecialCorporations.Cooperative.privateFor, ``SpecialCorporations.deduction_le,
            ``SpecialCorporations.private_not_public, ``SpecialCorporations.one_vote,
            ``SpecialCorporations.explain],
          uses := ["R254", "R227", "R136"] },
        { id := "R523", kind := .law, title := "Canadian, taxable Canadian, private and public corporations", citation := "ITA 89(1) \"Canadian corporation\", \"private corporation\", \"public corporation\", \"taxable Canadian corporation\"; ITR 4800, 4803"
          statement := "A corporation resident in Canada is Canadian if incorporated in Canada (through a Canadian-law " ++
            "reorganization of Canadian corporations, if formed by one) or resident since June 18, 1971; it is public " ++
            "while listed in Canada, and otherwise from a complying election or designation, or an earlier listing, " ++
            "until it elects or is designated out; it is private if resident, not public and not controlled by public " ++
            "or federal Crown corporations. Electing in needs a class qualified for distribution with 150 (or 300) " ++
            "outside holders of a block and $500, counting the greatest number of groups of small holders, and " ++
            "insiders at 80% or less; electing out needs insiders above 90% and fewer than 50 (or 100) such holders."
          lean := [``CorporationClasses.Corporation, ``CorporationClasses.Corporation.canadian,
            ``CorporationClasses.Corporation.taxableCanadian, ``CorporationClasses.Kind,
            ``CorporationClasses.Event, ``CorporationClasses.Event.effective, ``CorporationClasses.History,
            ``CorporationClasses.History.listedAt, ``CorporationClasses.History.carried,
            ``CorporationClasses.History.firstYearDeemed, ``CorporationClasses.History.isPublic,
            ``CorporationClasses.Controller, ``CorporationClasses.PrivateFacts,
            ``CorporationClasses.PrivateFacts.isPrivate, ``CorporationClasses.lastBecamePrivate,
            ``CorporationClasses.blockSize, ``CorporationClasses.meets, ``CorporationClasses.Holder,
            ``CorporationClasses.Distribution.qualified, ``CorporationClasses.ShareClass,
            ``CorporationClasses.ShareClass.groupsValid, ``CorporationClasses.ShareClass.groupBound,
            ``CorporationClasses.ShareClass.groupsGreatest, ``CorporationClasses.ShareClass.persons,
            ``CorporationClasses.ShareClass.electInConditions, ``CorporationClasses.electOutConditions,
            ``CorporationClasses.Filing.complete, ``CorporationClasses.electInComplies,
            ``CorporationClasses.electOutComplies, ``CorporationClasses.listed_public,
            ``CorporationClasses.public_not_private, ``CorporationClasses.taxable_canadian,
            ``CorporationClasses.groups_le, ``CorporationClasses.block_antitone,
            ``CorporationClasses.explain],
          uses := ["R195", "R522"] },
        { id := "R524", kind := .law, title := "Provincial mining taxes", citation := "ITA 20(1)(v); ITR 3900"
          statement := "A taxpayer deducts eligible provincial taxes on its income from mining operations (extraction, haulage " ++
            "to the mine's exit, processing to the prime metal or pellet stage) or on non-Crown royalties, paid to " ++
            "the province, its agent, or (for mining income) a municipality in lieu of non-residential property tax: " ++
            "those on the year's income, those paid in the year for an earlier year that was deductible there, not " ++
            "yet deducted and can no longer be reassessed, and interest on them paid to the province. Proven: an " ++
            "ineligible tax adds nothing, nothing is deducted twice, and a late payment waits while the earlier year " ++
            "is open."
          lean := [``MiningTaxes.Activity, ``MiningTaxes.Activity.mining, ``MiningTaxes.Royalty,
            ``MiningTaxes.Royalty.nonCrown, ``MiningTaxes.Basis, ``MiningTaxes.Payee, ``MiningTaxes.Tax,
            ``MiningTaxes.Payee.allowed, ``MiningTaxes.Tax.eligible, ``MiningTaxes.Liability,
            ``MiningTaxes.EarlierYear, ``MiningTaxes.EarlierYear.barred, ``MiningTaxes.current,
            ``MiningTaxes.lateEligible, ``MiningTaxes.late, ``MiningTaxes.InterestPayment,
            ``MiningTaxes.interest, ``MiningTaxes.allowed, ``MiningTaxes.ineligible_nothing,
            ``MiningTaxes.no_second_deduction, ``MiningTaxes.open_year_not_late, ``MiningTaxes.crown_royalty,
            ``MiningTaxes.explain],
          uses := ["R169", "R378"] },
        { id := "R525", kind := .law, title := "A life insurer's carrying cost on idle land and construction", citation := "ITR 2410"
          statement := "The amount 138(4.4) includes in a life insurer's income for idle land or a building under construction " ++
            "is the average 4301 rate for the period times the excess of the property's average cost over its average " ++
            "fair-rate acquisition debt (expenditures, borrowings and repayments weighted by the days left in the " ++
            "period), times the days over 365, less the property's income for the period. Proven: fully financed " ++
            "property carries nothing, and income reduces the amount dollar for dollar."
          lean := [``InsurerCarryingCost.Flow, ``InsurerCarryingCost.RateSpan, ``InsurerCarryingCost.Period,
            ``InsurerCarryingCost.Period.weighted, ``InsurerCarryingCost.Period.costDays,
            ``InsurerCarryingCost.Period.debtDays, ``InsurerCarryingCost.Period.excessDays,
            ``InsurerCarryingCost.Period.rateDays, ``InsurerCarryingCost.Period.averageCost,
            ``InsurerCarryingCost.Period.averageDebt, ``InsurerCarryingCost.Period.averageRateBp,
            ``InsurerCarryingCost.Period.carrying, ``InsurerCarryingCost.Period.prescribed,
            ``InsurerCarryingCost.Period.toPeriod, ``InsurerCarryingCost.financed_nil,
            ``InsurerCarryingCost.le_carrying, ``InsurerCarryingCost.income_reduces,
            ``InsurerCarryingCost.explain],
          uses := ["R340", "R98"] },
        { id := "R526", kind := .law, title := "Automobile allowances", citation := "ITA 18(1)(r); 6(1)(b)(v), (vii.1), (x), (xi); ITR 7306"
          statement := "An employee's motor vehicle allowance is tax-free only if reasonable, measured solely by kilometres " ++
            "driven for the employment, and not paired with a reimbursement of the same costs; a payer deducts " ++
            "tax-free allowances to an individual only up to 72 cents for each of the first 5,000 income-earning " ++
            "kilometres and 66 cents after (4 cents more in the territories), and allowances taxed to the individual " ++
            "in full. Proven: the deduction and the denial add up to the allowances, flat allowances are taxed and " ++
            "fully deductible, and taxed allowances are never limited."
          lean := [``AutomobileAllowances.prescribed, ``AutomobileAllowances.Allowance,
            ``AutomobileAllowances.Allowance.reasonable, ``AutomobileAllowances.Allowance.included,
            ``AutomobileAllowances.Individual, ``AutomobileAllowances.Individual.includedTotal,
            ``AutomobileAllowances.Individual.excludedTotal, ``AutomobileAllowances.Individual.limit,
            ``AutomobileAllowances.Individual.deductible, ``AutomobileAllowances.Individual.denied,
            ``AutomobileAllowances.deductible_add_denied, ``AutomobileAllowances.flat_included,
            ``AutomobileAllowances.included_full, ``AutomobileAllowances.rates,
            ``AutomobileAllowances.explain],
          uses := ["R97"] },
        { id := "R527", kind := .law, title := "The reserve for vessels' quadrennial surveys", citation := "ITA 20(1)(o), 12(1)(h); ITR 3600"
          statement := "A vessel owner reserves 1/4, 1/2 and 3/4 of its estimate of a quadrennial or special survey's expenses " ++
            "in the three years before the year it is scheduled for, and, if at the end of that year the vessel " ++
            "cannot yet sail, the estimate less the expenses incurred; each reserve is included in the next year's " ++
            "income. Proven: annual surveys have none, nothing is reserved once the vessel can sail, and the reserve " ++
            "never exceeds the estimate."
          lean := [``SurveyReserve.Kind, ``SurveyReserve.Kind.qualifies, ``SurveyReserve.Survey,
            ``SurveyReserve.Survey.reserve, ``SurveyReserve.deduction, ``SurveyReserve.inclusion,
            ``SurveyReserve.net, ``SurveyReserve.annual_none, ``SurveyReserve.completed_nil,
            ``SurveyReserve.reserve_le, ``SurveyReserve.explain],
          uses := ["R78"] },
        { id := "R528", kind := .law, title := "Insurance swaps and specified Canadian risks", citation := "ITA 95(2)(a.21) to (a.24)"
          statement := "A foreign affiliate's foreign insurance risks are deemed specified Canadian risks when the affiliate or " ++
            "a non-arm's length party enters into arrangements tying the pool's results to another insurer's policies " ++
            "that are 10% or more Canadian; risks insured in a series meant to avoid the rules are deemed specified " ++
            "too; and the activities under those arrangements are a separate non-active business. The (a.2) inclusion " ++
            "then follows on the risks so classified. Proven: tracking under 10% Canadian deems nothing, Canadian " ++
            "risks are always specified, and without a swap or avoidance only ordinary Canadian risks count."
          lean := [``InsuranceSwaps.Subject, ``InsuranceSwaps.InsuredRisk, ``InsuranceSwaps.Subject.specified,
            ``InsuranceSwaps.Swap, ``InsuranceSwaps.Swap.deems, ``InsuranceSwaps.Affiliate,
            ``InsuranceSwaps.Affiliate.swapDeems, ``InsuranceSwaps.Affiliate.specified,
            ``InsuranceSwaps.Affiliate.specifiedIncome, ``InsuranceSwaps.Affiliate.premiums,
            ``InsuranceSwaps.Affiliate.armsLengthForeignPremiums,
            ``InsuranceSwaps.Affiliate.separateBusinessIncome, ``InsuranceSwaps.Affiliate.included,
            ``InsuranceSwaps.under_ten, ``InsuranceSwaps.canadian_specified, ``InsuranceSwaps.plain_risks,
            ``InsuranceSwaps.explain],
          uses := ["R226"] },
        { id := "R529", kind := .law, title := "Foreign oil and gas production taxes", citation := "ITA 12(1)(o.1); 126(5); 126(7) \"foreign oil and gas business\", \"production tax amount\", \"taxing country\""
          statement := "A resident carrying on an oil and gas extraction business in a country with a general income tax " ++
            "includes in income the government's take under a production sharing arrangement (computed on production " ++
            "over a cost allowance, not an income tax and not called a royalty), and is deemed to have paid foreign " ++
            "income tax of the lesser of that amount and 25% (26.5% for 2011 days) of its income from the business " ++
            "less the income tax it paid there. Proven: the deemed tax never exceeds the production tax amount, " ++
            "nothing is deemed once taxes reach the notional rate, and royalties never count."
          lean := [``ForeignOilGas.Levy, ``ForeignOilGas.Levy.production, ``ForeignOilGas.Business,
            ``ForeignOilGas.Business.foreignOilGas, ``ForeignOilGas.Business.productionTaxAmount,
            ``ForeignOilGas.Business.inclusion, ``ForeignOilGas.Business.income,
            ``ForeignOilGas.Business.notionalTax, ``ForeignOilGas.Business.deemedTax,
            ``ForeignOilGas.Business.businessIncomeTax, ``ForeignOilGas.Business.withDeemed,
            ``ForeignOilGas.deemed_le, ``ForeignOilGas.taxed_enough, ``ForeignOilGas.royalty_out,
            ``ForeignOilGas.explain],
          uses := ["R174"] },
        { id := "R530", kind := .law, title := "Spreading a financial institution's residual gain or loss", citation := "ITR 9200(1), (2), 9201, 9202(1) to (5), 9203(1), (3), (4), 9204(1) to (4), (5.1)"
          statement := "A financial institution spreads the residual portion of its gain or loss on a specified debt obligation " ++
            "from the disposition to the amortization date (the financial statements' period, the next rate reset of " ++
            "a floating-rate note, or the final payment), at most 20 years, or to the weighted average date of a " ++
            "block of 50 or more; recognizes it at once if the obligation is prescribed (amortizing within two years " ++
            "unless it elected out under GAAP, de minimis by election, or extinguished or settleable at any time); " ++
            "and on a winding-up, partnership continuation or insurance transfer the predecessor's year is taken to " ++
            "end at the transfer. Proven: the allocations add up to the residual portion, the split between " ++
            "predecessor and successor loses nothing, and a debtor's settlement right always makes the obligation " ++
            "prescribed."
          lean := [``ResidualAmortization.Obligation, ``ResidualAmortization.later,
            ``ResidualAmortization.earlier, ``ResidualAmortization.Obligation.floating,
            ``ResidualAmortization.Obligation.amortizationDate, ``ResidualAmortization.Legacy,
            ``ResidualAmortization.Legacy.transition, ``ResidualAmortization.Election,
            ``ResidualAmortization.Election.onTime, ``ResidualAmortization.Election.applies,
            ``ResidualAmortization.Year, ``ResidualAmortization.Disposition,
            ``ResidualAmortization.Disposition.shortTerm, ``ResidualAmortization.Year.optedOut,
            ``ResidualAmortization.Year.threshold, ``ResidualAmortization.Disposition.deMinimis,
            ``ResidualAmortization.Disposition.settleable, ``ResidualAmortization.Disposition.prescribed,
            ``ResidualAmortization.Method, ``ResidualAmortization.Method.allowed,
            ``ResidualAmortization.Obligation.periodEnd, ``ResidualAmortization.Obligation.periodDays,
            ``ResidualAmortization.Batch, ``ResidualAmortization.Group, ``ResidualAmortization.Group.count,
            ``ResidualAmortization.Group.qualifies, ``ResidualAmortization.Group.weightedDays,
            ``ResidualAmortization.periodDays, ``ResidualAmortization.daysIn, ``ResidualAmortization.spread,
            ``ResidualAmortization.schedule, ``ResidualAmortization.Succession,
            ``ResidualAmortization.successionYearEnds, ``ResidualAmortization.split,
            ``ResidualAmortization.Cessation, ``ResidualAmortization.Cessation.accelerates,
            ``ResidualAmortization.explain, ``ResidualAmortization.book_governs,
            ``ResidualAmortization.settleable_prescribed, ``ResidualAmortization.par_no_transition,
            ``ResidualAmortization.spread_sum, ``ResidualAmortization.split_total,
            ``ResidualAmortization.reorganization_spreads],
          uses := ["R241", "R378"] },
        { id := "R531", kind := .law, title := "Prescribed persons and property of the financial institution rules", citation := "ITR 6209; 9000; 9001(1), (2); 9002(1) to (5); 9002.1; 9003; 9004"
          statement := "The Business Development Bank, Farm Credit Canada, BDC Capital and a new related segregated fund trust " ++
            "of at most $5 million are not financial institutions. A financial institution does not mark to market " ++
            "shares of a qualified small business corporation (a CCPC eligible under 5100(1) with group assets of at " ++
            "most $50 million and 500 employees), a bank's designated-country debts, lending-asset and term preferred " ++
            "shares, a credit union's shares of a corporation that credit unions hold and control (looking through " ++
            "partnerships with half the value), or unlisted payment card shares; a financing lease reported as a " ++
            "loan, with CCA available, is not a specified debt obligation; and a bank's loan-substitute preferred " ++
            "share is a lending asset while mark-to-market property and inventory are not. Proven: a prescribed share " ++
            "is never marked to market, a financing lease is never a specified debt obligation, mark-to-market " ++
            "property is never a lending asset, and a group of more than 500 employees never qualifies."
          lean := [``PrescribedMarkToMarket.Person, ``PrescribedMarkToMarket.Person.prescribed,
            ``PrescribedMarkToMarket.Corporation, ``PrescribedMarkToMarket.Corporation.qualified,
            ``PrescribedMarkToMarket.SmallBusinessShare,
            ``PrescribedMarkToMarket.SmallBusinessShare.prescribed, ``PrescribedMarkToMarket.BankDebt,
            ``PrescribedMarkToMarket.BankDebt.prescribed, ``PrescribedMarkToMarket.Share,
            ``PrescribedMarkToMarket.Share.termPreferred, ``PrescribedMarkToMarket.Share.prescribed,
            ``PrescribedMarkToMarket.Share.significantInterestPrescribed, ``PrescribedMarkToMarket.Holder,
            ``PrescribedMarkToMarket.Member, ``PrescribedMarkToMarket.Partnership,
            ``PrescribedMarkToMarket.Shareholding, ``PrescribedMarkToMarket.Partnership.lookedThrough,
            ``PrescribedMarkToMarket.Partnership.allocated, ``PrescribedMarkToMarket.Shareholding.effective,
            ``PrescribedMarkToMarket.Shareholding.creditUnionVotes,
            ``PrescribedMarkToMarket.Shareholding.creditUnionValue,
            ``PrescribedMarkToMarket.Shareholding.otherVotes,
            ``PrescribedMarkToMarket.Shareholding.prescribed, ``PrescribedMarkToMarket.Issuer,
            ``PrescribedMarkToMarket.paymentCard, ``PrescribedMarkToMarket.financingLease,
            ``PrescribedMarkToMarket.PreferredShare, ``PrescribedMarkToMarket.PreferredShare.prescribed,
            ``PrescribedMarkToMarket.excludedFromLending, ``PrescribedMarkToMarket.lendingAsset,
            ``PrescribedMarkToMarket.classify, ``PrescribedMarkToMarket.classifyDebt,
            ``PrescribedMarkToMarket.explain, ``PrescribedMarkToMarket.big_group,
            ``PrescribedMarkToMarket.lease_not_specified, ``PrescribedMarkToMarket.prescribed_not_marked,
            ``PrescribedMarkToMarket.marked_not_lending, ``PrescribedMarkToMarket.significant_prescribed],
          uses := ["R243", "R378"] },
        { id := "R532", kind := .law, title := "Adjusting a financial institution's accrued return on debt", citation := "ITR 9103(1), (3) to (5); 9104(1) to (3)"
          statement := "In accruing a financial institution's return on a specified debt obligation, a right to exchange it for " ++
            "shares is disregarded, the cost reduced by the right's part if 5% or more; amended payment terms are " ++
            "reflected by redetermining the level-yield return from the amendment on the balance then; in the first " ++
            "year under 142.3(1) what was already included is not included again and otherwise untaxed earlier " ++
            "interest is included over its cost; and a foreign-currency obligation's tax basis at the year-end rate " ++
            "less its Canadian-dollar basis is included if positive and deducted if negative. Proven: the inclusion " ++
            "less the deduction is the accrued return plus both adjustments, a right under 5% leaves the cost alone, " ++
            "the first-year exclusion never increases a return, and an unchanged value gives no exchange adjustment."
          lean := [``DebtAccrualAdjustments.significantRight, ``DebtAccrualAdjustments.adjustedCost,
            ``DebtAccrualAdjustments.amended, ``DebtAccrualAdjustments.excludePrior,
            ``DebtAccrualAdjustments.preInitialInterest, ``DebtAccrualAdjustments.prepaid,
            ``DebtAccrualAdjustments.Holding, ``DebtAccrualAdjustments.Holding.adjustment,
            ``DebtAccrualAdjustments.included, ``DebtAccrualAdjustments.deducted,
            ``DebtAccrualAdjustments.explain, ``DebtAccrualAdjustments.net,
            ``DebtAccrualAdjustments.small_right, ``DebtAccrualAdjustments.excludePrior_le,
            ``DebtAccrualAdjustments.no_change],
          uses := ["R242"] },
        { id := "R533", kind := .law, title := "A bank's prescribed reserve for designated-country exposures", citation := "ITR 8000; 8002; 8003; 8005; 8006"
          statement := "A bank's prescribed reserve amount for 20(1)(l)(ii)(C) is the lesser of its reported provisions for " ++
            "designated-country exposures and 45% of the amortized cost plus acquisition discounts of its reported " ++
            "exposure loans less those discounts, the year's specific reserves and net write-offs, plus the same " ++
            "formula for the 2019 Mexican collateralized bonds; a share's principal is its outstanding issue price, " ++
            "an exchanged loan keeps the former loan's principal, pre-1988 arm's length loans are out by election, " ++
            "and a related holder's replacement loan bought below 55 cents is the bank's. Proven: without the Mexican " ++
            "bonds it never exceeds the reported provisions, only banks have one, a par loan contributes 45% of its " ++
            "cost, and an elected-out loan never counts."
          lean := [``DesignatedCountryReserve.Form, ``DesignatedCountryReserve.Loan,
            ``DesignatedCountryReserve.Loan.principalOnAcquisition, ``DesignatedCountryReserve.Loan.cost,
            ``DesignatedCountryReserve.Loan.discount, ``DesignatedCountryReserve.Loan.charged,
            ``DesignatedCountryReserve.Loan.exposure, ``DesignatedCountryReserve.formula,
            ``DesignatedCountryReserve.RelatedLoan, ``DesignatedCountryReserve.RelatedLoan.deepDiscount,
            ``DesignatedCountryReserve.RelatedLoan.deemed, ``DesignatedCountryReserve.RelatedLoan.asBanks,
            ``DesignatedCountryReserve.Bank, ``DesignatedCountryReserve.Bank.allLoans,
            ``DesignatedCountryReserve.Bank.exposureAmount, ``DesignatedCountryReserve.Bank.specifiedAmount,
            ``DesignatedCountryReserve.Bank.prescribedReserve,
            ``DesignatedCountryReserve.Bank.forLendingReserves, ``DesignatedCountryReserve.explain,
            ``DesignatedCountryReserve.capped, ``DesignatedCountryReserve.banks_only,
            ``DesignatedCountryReserve.par_loan, ``DesignatedCountryReserve.elected_out],
          uses := ["R306"] },
        { id := "R534", kind := .law, title := "The prescribed manner of valuing inventory and livestock", citation := "ITR 1800; 1801; 1802(1) to (5)"
          statement := "A business may value all its inventory at fair market value instead of the lower of cost and value; a " ++
            "breeder may elect to value each class of its animals (not registered animals, feedlot purchases or a " ++
            "drover's stock) at a unit price, the previous year's value per head of the class or a price the Minister " ++
            "sets, or at market value if lower, until it revokes the election, after which electing again needs the " ++
            "Minister. Proven: fair market value is never below the lower of cost and value, the market option never " ++
            "raises a class's value, and registered animals are never on the unit-price method."
          lean := [``PrescribedInventory.recordsSufficient, ``PrescribedInventory.atMarket,
            ``PrescribedInventory.marketClosing, ``PrescribedInventory.Excluded,
            ``PrescribedInventory.AnimalClass, ``PrescribedInventory.AnimalClass.unitPrice,
            ``PrescribedInventory.AnimalClass.value, ``PrescribedInventory.Election,
            ``PrescribedInventory.Election.applies, ``PrescribedInventory.mayElectAgain,
            ``PrescribedInventory.Fallback, ``PrescribedInventory.AnimalClass.closing,
            ``PrescribedInventory.explain, ``PrescribedInventory.market_ge,
            ``PrescribedInventory.market_option_le, ``PrescribedInventory.registered_out],
          uses := ["R148"] },
        { id := "R535", kind := .law, title := "Computing a foreign affiliate's income: upstream loans, forgiveness, spin-offs, location and losses", citation := "ITA 95(2)(g.04), (g.1), (g.2), (j), (w), (x)"
          statement := "A creditor affiliate's currency gain or loss on an upstream loan's repayment is reduced by the borrowing " ++
            "party's 39(2.1) reduction divided by the qualifying entities' participating percentage (and, for a " ++
            "creditor partnership, the affiliate members' share), so the two sides cancel; in FAPI a forgiven " ++
            "commercial debt reduces nothing and is included in full; a foreign spin-off election is filed by the " ++
            "Canadian shareholder, or jointly by all of them; an active business is carried on in a foreign country " ++
            "only through a permanent establishment there and in Canada only as taxed here; and losses follow the " ++
            "income rules. Proven: the reduction never exceeds the creditor's gain or loss, a wholly-owned creditor's " ++
            "mirror amount is eliminated, a non-commercial debt adds nothing, and an amount is never both income and " ++
            "a loss."
          lean := [``AffiliateComputation.Creditor, ``AffiliateComputation.reduction,
            ``AffiliateComputation.adjusted, ``AffiliateComputation.creditorSide,
            ``AffiliateComputation.commercial, ``AffiliateComputation.forgivenessAmount,
            ``AffiliateComputation.fapiA1, ``AffiliateComputation.electionFiled,
            ``AffiliateComputation.Country, ``AffiliateComputation.Country.share,
            ``AffiliateComputation.Country.carriesOn, ``AffiliateComputation.carriedOn,
            ``AffiliateComputation.loss, ``AffiliateComputation.income, ``AffiliateComputation.explain,
            ``AffiliateComputation.reduction_le, ``AffiliateComputation.wholly_owned,
            ``AffiliateComputation.not_commercial, ``AffiliateComputation.income_or_loss],
          uses := ["R228", "R173"] },
        { id := "R536", kind := .law, title := "Straddle years, amounts left out of the accelerated additions, and transfers that skip the half-year rule", citation := "ITR 1100(2.01), (2.011), (2.02), (2.021), (2.2), (2.21), (2.3), (2.4)"
          statement := "In a taxation year that straddles a change in the first-year factor (2023 into 2024, 2025 into 2026, and " ++
            "for A.1 2029 into 2030, 2031 into 2032, and 2026 into 2027 for Classes 44, 46 and 50), the factor is the " ++
            "average of the two calendar years' factors weighted by what became available for use in each; amounts " ++
            "incurred on property that is accelerated only because no one claimed CCA on it before are left out of D, " ++
            "and go into F, if incurred before the cutoff (unless bought from a dealer's inventory) or deemed " ++
            "deducted later; property acquired from a non-arm's-length person or in a butterfly, which the transferor " ++
            "had owned from at least 364 days before the end of the acquirer's year, is not subject to the half-year " ++
            "rule, becomes available for use when it did for the transferor, and leaves the transferor's G; deemed " ++
            "reacquisitions count as such transfers; and Class 10 property that would be Class 16(e) is disposed of " ++
            "as Class 16. Proven: what is left out never exceeds what was incurred, a property the transfer rule " ++
            "reaches is never in F, the transferor's G is then nil, a 251(5)(b) right alone does not qualify, and " ++
            "outside the straddle years the factor is the year end's."
          lean := [``HalfYearTransfers.Year, ``HalfYearTransfers.blend, ``HalfYearTransfers.spans,
            ``HalfYearTransfers.aStraddle, ``HalfYearTransfers.a1ce, ``HalfYearTransfers.a1Straddle,
            ``HalfYearTransfers.aFor, ``HalfYearTransfers.a1For, ``HalfYearTransfers.Incentive,
            ``HalfYearTransfers.cutoff, ``HalfYearTransfers.Incurred, ``HalfYearTransfers.leftOut,
            ``HalfYearTransfers.total, ``HalfYearTransfers.leftOutSum, ``HalfYearTransfers.inD,
            ``HalfYearTransfers.toF, ``HalfYearTransfers.Transfer,
            ``HalfYearTransfers.Transfer.ownedLongEnough, ``HalfYearTransfers.Transfer.applies,
            ``HalfYearTransfers.Transfer.availableForUse, ``HalfYearTransfers.Transfer.property,
            ``HalfYearTransfers.deemedReacquisition, ``HalfYearTransfers.Transfer.transferorG,
            ``HalfYearTransfers.proceedsClass, ``HalfYearTransfers.explain, ``HalfYearTransfers.leftOut_le,
            ``HalfYearTransfers.toF_le, ``HalfYearTransfers.applies_not_in_F,
            ``HalfYearTransfers.transferor_nil, ``HalfYearTransfers.right_alone,
            ``HalfYearTransfers.no_straddle],
          uses := ["R476"] },
        { id := "R537", kind := .law, title := "Specified energy property: capital cost allowance limited to the income from it", citation := "ITR 1100(24) to (29)"
          statement := "Capital cost allowance on Class 34, 43.1, 43.2, 47 and 48 property that is specified energy property may " ++
            "not exceed the taxpayer's income from those classes (other property of the classes after its maximum " ++
            "allowance, specified energy property before it, with its share of partnerships') less its losses from " ++
            "specified energy property, unless its principal business is manufacturing or processing, mining or " ++
            "energy. Property is specified energy property unless the owner uses it in its own Canadian business or " ++
            "Canadian property, or a leasing or energy equipment corporation with at least 90% of its gross revenue " ++
            "from that business leases it to such a user or an exempt corporation; Class 34 property acquired before " ++
            "February 10, 1988, 1988 and 1989 commitments, transfers from a non-arm's-length person whose property " ++
            "was excluded and replacements of excluded property are outside it. Proven: the allowance never exceeds " ++
            "the amount otherwise allowed or, unless exempt, the limit; an exempt owner claims in full; property used " ++
            "in the owner's own business or outside the five classes is never specified energy property; and an " ++
            "individual's leases never take it out."
          lean := [``SpecifiedEnergyProperty.energyClass, ``SpecifiedEnergyProperty.Principal,
            ``SpecifiedEnergyProperty.Owner, ``SpecifiedEnergyProperty.Owner.exempt,
            ``SpecifiedEnergyProperty.Owner.lessor, ``SpecifiedEnergyProperty.Property,
            ``SpecifiedEnergyProperty.specified, ``SpecifiedEnergyProperty.Source,
            ``SpecifiedEnergyProperty.incomes, ``SpecifiedEnergyProperty.losses,
            ``SpecifiedEnergyProperty.limit, ``SpecifiedEnergyProperty.allowed,
            ``SpecifiedEnergyProperty.explain, ``SpecifiedEnergyProperty.allowed_le,
            ``SpecifiedEnergyProperty.allowed_le_limit, ``SpecifiedEnergyProperty.exempt_full,
            ``SpecifiedEnergyProperty.own_use, ``SpecifiedEnergyProperty.other_class,
            ``SpecifiedEnergyProperty.individual_lease],
          uses := ["R96", "R211"] },
        { id := "R538", kind := .law, title := "What leasing property is, computer tax shelter property, patents paid for by use, and railway sidings", citation := "ITR 1100(8), (9), (9.1), (17) to (20.2)"
          statement := "Leasing property is depreciable property (not rental property, computer tax shelter property or Class " ++
            "10(w) or 12(n) property) used in the year principally to earn rent, royalty or leasing revenue, an " ++
            "unused year following the first use, but not property leased to a dealer who undertakes to sell the " ++
            "lessor's goods, property committed to before May 26, 1976, or property received from a non-arm's-length " ++
            "person or in a butterfly, or replacing property, that was outside the definition for those reasons; " ++
            "revenue from the use or occupation of property, and ancillary services, is rent unless a corporation, a " ++
            "personally active individual or a partnership two-thirds owned by them uses it in its business. Software " ++
            "and Class 50 and 52 property held as or by a tax shelter investment is computer tax shelter property, " ++
            "whose allowance is limited to the income of the businesses that use it. A patent paid for by use may be " ++
            "deducted at the use-based cost plus the ordinary allowance on the rest, up to the undepreciated capital " ++
            "cost, and a railway siding that does not become the payer's property at 4% a year on the declining " ++
            "balance. Proven: rental and computer tax shelter property are never leasing property, the limits never " ++
            "exceed the amount otherwise allowed or the undepreciated capital cost, a corporation's occupancy revenue " ++
            "from its own business is not rent, and the siding deduction never exceeds what is left."
          lean := [``LeasingPropertyRules.Holder, ``LeasingPropertyRules.Holder.exempt,
            ``LeasingPropertyRules.Revenue, ``LeasingPropertyRules.rentRevenue,
            ``LeasingPropertyRules.principallyRent, ``LeasingPropertyRules.Asset,
            ``LeasingPropertyRules.leasing, ``LeasingPropertyRules.computerShelter,
            ``LeasingPropertyRules.sum, ``LeasingPropertyRules.shelterAllowed,
            ``LeasingPropertyRules.straightLine, ``LeasingPropertyRules.class14Patent,
            ``LeasingPropertyRules.class44Patent, ``LeasingPropertyRules.siding,
            ``LeasingPropertyRules.explain, ``LeasingPropertyRules.rental_not_leasing,
            ``LeasingPropertyRules.shelter_not_leasing, ``LeasingPropertyRules.shelterAllowed_le,
            ``LeasingPropertyRules.class14_le, ``LeasingPropertyRules.class44_le,
            ``LeasingPropertyRules.corporation_business, ``LeasingPropertyRules.siding_le],
          uses := ["R211", "R96"] },
        { id := "R539", kind := .law, title := "Leasehold interests, limited-life property and the Class 14.1 additional allowance", citation := "ITR 1100(1)(b), (c), (c.1); Schedule III"
          statement := "A tenant's leasehold improvements (Class 13) are written off part by part: each year's cost over the " ++
            "lesser of five years and the number of whole 12-month periods (at most 40) from the start of the year it " ++
            "was incurred to the end of the lease and its first renewal term, never more than what is left, nil once " ++
            "claims and proceeds recover the interest or the class is exhausted, and in the year incurred at half (or " ++
            "150% for accelerated property), within the class's undepreciated capital cost; limited-life property " ++
            "(Class 14) is written off over its remaining life by days, plus half or a quarter in the first year for " ++
            "accelerated property; and for years ending before 2027 Class 14.1 gets 2% more of the 2017 balance and a " ++
            "top-up to $500. Proven: the Class 13 and 14 deductions never exceed the undepreciated capital cost, a " ++
            "leasehold portion is never more than a fifth of the part or what is left of it, there is always at least " ++
            "one period, and the Class 14.1 addition ends after 2026."
          lean := [``LeaseholdsAndLimitedLife.months, ``LeaseholdsAndLimitedLife.periods,
            ``LeaseholdsAndLimitedLife.Kind, ``LeaseholdsAndLimitedLife.Part,
            ``LeaseholdsAndLimitedLife.Part.leaseEnd, ``LeaseholdsAndLimitedLife.Part.portion,
            ``LeaseholdsAndLimitedLife.Part.allowance, ``LeaseholdsAndLimitedLife.total,
            ``LeaseholdsAndLimitedLife.class13, ``LeaseholdsAndLimitedLife.Incentive,
            ``LeaseholdsAndLimitedLife.LimitedLife, ``LeaseholdsAndLimitedLife.LimitedLife.apportioned,
            ``LeaseholdsAndLimitedLife.LimitedLife.quarters, ``LeaseholdsAndLimitedLife.LimitedLife.amount,
            ``LeaseholdsAndLimitedLife.sumLife, ``LeaseholdsAndLimitedLife.class14,
            ``LeaseholdsAndLimitedLife.Goodwill, ``LeaseholdsAndLimitedLife.Goodwill.twoPercent,
            ``LeaseholdsAndLimitedLife.Goodwill.topUp, ``LeaseholdsAndLimitedLife.Goodwill.additional,
            ``LeaseholdsAndLimitedLife.explain, ``LeaseholdsAndLimitedLife.class13_le,
            ``LeaseholdsAndLimitedLife.portion_le_fifth, ``LeaseholdsAndLimitedLife.portion_le_left,
            ``LeaseholdsAndLimitedLife.periods_pos, ``LeaseholdsAndLimitedLife.class14_le,
            ``LeaseholdsAndLimitedLife.goodwill_after_2026],
          uses := ["R96", "R476"] },
        { id := "R540", kind := .law, title := "Inventory bad debts, deemed interest, holding company dividends, non-life insurers and the treaty branch rate", citation := "ITA 12.4, 80.5, 139.2, 141.1, 219.2"
          statement := "When inventory on which bad debts were deducted under 20(1)(p) is disposed of, the deductions in excess " ++
            "of the 12(1)(i) recoveries come back into income; a benefit deemed by 80.4 is interest paid on borrowed " ++
            "money for 20(1)(c) and 8(1)(j); a mutual holding corporation's distribution to a policyholder is a " ++
            "dividend of the property's value; a non-life insurer is not a private corporation for safe income, the " ++
            "capital dividend account, 123.3 and the dividend refund; and where a treaty limits only the tax on a " ++
            "wholly-owned subsidiary's dividends, the branch tax rate is that limit. Proven: the inventory inclusion " ++
            "never exceeds the deductions, a non-life insurer has no capital dividend account as a private " ++
            "corporation, and a life insurer is unaffected."
          lean := [``ResidualBusinessRules.inventoryInclusion, ``ResidualBusinessRules.deemedInterest,
            ``ResidualBusinessRules.mhcDividend, ``ResidualBusinessRules.Purpose,
            ``ResidualBusinessRules.isPrivate, ``ResidualBusinessRules.branchRate,
            ``ResidualBusinessRules.explain, ``ResidualBusinessRules.inclusion_le,
            ``ResidualBusinessRules.not_private_cda, ``ResidualBusinessRules.life_insurer_unaffected],
          uses := ["R77", "R46", "R178"] },
        { id := "R541", kind := .law, title := "Units-of-production allowances on timber limits, woods assets and industrial mineral mines", citation := "ITR 1100(1)(e), (f), (g); Schedules IV, V, VI"
          statement := "An industrial mineral mine or right, and a timber limit or cutting right, are written off by the units " ++
            "mined or cut at a rate: in the first year the capital cost less the residual value (and, for timber, " ++
            "less the survey costs) over the units in the mine or limit, times 1.5 or 1.25 for accelerated or " ++
            "reaccelerated property; afterwards that rate without the enhancement, the last rate used, or, where the " ++
            "estimates prove wrong, the undepreciated capital cost less the residual value over the units remaining; " ++
            "plus, for timber, a tenth of the survey costs; with an election to deduct the lesser of $100 and the " ++
            "year's sales instead. Class 15 woods assets are written off by the timber cut over the timber left on " ++
            "each limit, enhanced in the year of acquisition. Proven: each allowance is within the undepreciated " ++
            "capital cost, the election never exceeds $100, the survey part never exceeds what is left, and without " ++
            "an incentive the first year's rate is the plain one."
          lean := [``UnitsOfProduction.Incentive, ``UnitsOfProduction.Incentive.quarters,
            ``UnitsOfProduction.Rate, ``UnitsOfProduction.Rate.apply, ``UnitsOfProduction.Later,
            ``UnitsOfProduction.Mine, ``UnitsOfProduction.rateFor, ``UnitsOfProduction.Mine.rate,
            ``UnitsOfProduction.Mine.allowance, ``UnitsOfProduction.Limit, ``UnitsOfProduction.Limit.rate,
            ``UnitsOfProduction.Limit.surveyPart, ``UnitsOfProduction.Limit.allowance,
            ``UnitsOfProduction.WoodsPart, ``UnitsOfProduction.WoodsPart.amount, ``UnitsOfProduction.class15,
            ``UnitsOfProduction.explain, ``UnitsOfProduction.mine_le, ``UnitsOfProduction.limit_le,
            ``UnitsOfProduction.election_le, ``UnitsOfProduction.woods_le, ``UnitsOfProduction.survey_le,
            ``UnitsOfProduction.plain_first],
          uses := ["R96", "R476"] },
        { id := "R543", kind := .law, title := "The rest of a corporation's gifts: receipts, partnership gifts, ecological values, options, returned property: 110.1(2), (4), (5), (7), (10) to (18)", citation := "ITA 110.1(2), (4), (5), (7), (10) to (18)"
          statement := "A corporation's gift counts only with a filed receipt (and, for cultural and ecological gifts, their " ++
            "certificates); a corporate partner is deemed to give its share of a partnership's gifts in its year in " ++
            "which the fiscal period ends; an ecological gift is valued as the Minister of the Environment " ++
            "determines, a covenant at no less than the reduction in the land's value; a gift 118.1(13) would place " ++
            "after the corporation ceased to exist counts in its last year, unless it was amalgamated or wound up; " ++
            "options granted to a donee and property returned by a donee follow the individual's rules, the amounts " ++
            "going to the 110.1(1)(a) total; and a cash gift made by February 2025 after a year ending between " ++
            "November 15 and December 31, 2024 may count in that year. Proven: no receipt, no deduction; an " ++
            "ecological gift needs its certificates; a partner's share is within the gift; a covenant is never valued " ++
            "below the land's loss; and the option and returned-property amounts stay within the values."
          lean := [``CorporateGiftRules.Kind, ``CorporateGiftRules.Evidence,
            ``CorporateGiftRules.Evidence.evidenced, ``CorporateGiftRules.counted,
            ``CorporateGiftRules.PartnershipGift, ``CorporateGiftRules.PartnershipGift.share,
            ``CorporateGiftRules.Ecological, ``CorporateGiftRules.Ecological.value,
            ``CorporateGiftRules.Ceased, ``CorporateGiftRules.Ceased.year, ``CorporateGiftRules.grantAmount,
            ``CorporateGiftRules.exercisedAmount, ``CorporateGiftRules.exercisedProceeds,
            ``CorporateGiftRules.soldAmount, ``CorporateGiftRules.returnedGift,
            ``CorporateGiftRules.returnedProceeds, ``CorporateGiftRules.informationReturn,
            ``CorporateGiftRules.Form, ``CorporateGiftRules.Extension, ``CorporateGiftRules.Extension.applies,
            ``CorporateGiftRules.Extension.year, ``CorporateGiftRules.explain,
            ``CorporateGiftRules.no_receipt, ``CorporateGiftRules.ecological_needs_certificates,
            ``CorporateGiftRules.partnership_share_le, ``CorporateGiftRules.covenant_ge,
            ``CorporateGiftRules.amalgamated_keeps, ``CorporateGiftRules.exercised_split,
            ``CorporateGiftRules.sold_le, ``CorporateGiftRules.same_returned,
            ``CorporateGiftRules.other_form],
          uses := ["R69", "R127", "R128"] },
        { id := "R544", kind := .law, title := "A bankrupt corporation: 128(1)", citation := "ITA 128(1)"
          statement := "When a corporation becomes a bankrupt, the trustee is its agent and the estate is not a trust; its " ++
            "income is computed as if its property had stayed its own and the trustee's dealings were its own; a " ++
            "taxation year ends the day before the bankruptcy and a new one begins that day; unpaid tax for years " ++
            "ending while it is bankrupt is owed jointly by the corporation and the trustee, the trustee only up to " ++
            "the property it holds; it is not associated with any corporation in those years; and after an absolute " ++
            "discharge its losses of earlier years are no longer deductible. Proven: the trustee never owes more than " ++
            "it holds or than the corporation owes; no association in a bankrupt year; an absolute discharge wipes " ++
            "out all earlier losses; and the estate's income is the corporation's."
          lean := [``CorporateBankruptcy.Years, ``CorporateBankruptcy.Years.endOfCurrent,
            ``CorporateBankruptcy.Years.nextStart, ``CorporateBankruptcy.Years.cutShort,
            ``CorporateBankruptcy.Liability, ``CorporateBankruptcy.Liability.corporation,
            ``CorporateBankruptcy.Liability.trustee, ``CorporateBankruptcy.canBeAssociated,
            ``CorporateBankruptcy.Loss, ``CorporateBankruptcy.Discharge,
            ``CorporateBankruptcy.Discharge.deductible, ``CorporateBankruptcy.Discharge.available,
            ``CorporateBankruptcy.Income, ``CorporateBankruptcy.Income.corporation,
            ``CorporateBankruptcy.Income.trustee, ``CorporateBankruptcy.estateIsTrust,
            ``CorporateBankruptcy.explain, ``CorporateBankruptcy.trustee_le,
            ``CorporateBankruptcy.not_associated, ``CorporateBankruptcy.discharge_wipes,
            ``CorporateBankruptcy.no_discharge, ``CorporateBankruptcy.income_is_corporations],
          uses := ["R71", "R73", "R215"] },
        { id := "R545", kind := .law, title := "An amalgamation is not an acquisition of control, for the bump: 88(4)", citation := "ITA 88(4)"
          statement := "For the bump on a winding-up or amalgamation (88(1)(c) to (d.3)), control is not acquired because of an " ++
            "amalgamation and the amalgamated corporation continues each predecessor, so the time control was last " ++
            "acquired carries through; but on a triangular (87(9)) amalgamation, control of a predecessor the parent " ++
            "did not control is deemed acquired immediately before it. Proven: an ordinary amalgamation, or a " ++
            "triangular one of a controlled predecessor, changes nothing; a triangular one bringing in an outside " ++
            "corporation sets the time to the amalgamation."
          lean := [``AmalgamationControl.Event, ``AmalgamationControl.deemedAcquisition,
            ``AmalgamationControl.step, ``AmalgamationControl.lastAcquired,
            ``AmalgamationControl.isAcquisition, ``AmalgamationControl.explain,
            ``AmalgamationControl.ordinary_keeps, ``AmalgamationControl.controlled_keeps,
            ``AmalgamationControl.triangular_new, ``AmalgamationControl.append_ordinary],
          uses := ["R158", "R32"] },
        { id := "R546", kind := .law, title := "A legal representative's liability, and the clearance certificate: 159(1) to (3.1)", citation := "ITA 159(1), (2), (3), (3.1)"
          statement := "A legal representative (a liquidator, receiver, executor or the like) is jointly liable for the " ++
            "taxpayer's unpaid amounts to the extent of the taxpayer's property it holds, and the Minister may act " ++
            "against the taxpayer in its name; before distributing that property (other than as a trustee in " ++
            "bankruptcy) it must obtain a clearance certificate, and one that distributes or appropriates property " ++
            "without it is personally liable for the amounts owing, to the extent of the value distributed. Proven: " ++
            "with a certificate, or as a trustee in bankruptcy, there is no personal liability; the liability never " ++
            "exceeds what was distributed or what is owed; and the joint liability never exceeds the property held."
          lean := [``LegalRepresentatives.Facts, ``LegalRepresentatives.certifiedAmounts,
            ``LegalRepresentatives.jointLiability, ``LegalRepresentatives.certificateRequired,
            ``LegalRepresentatives.personalLiability, ``LegalRepresentatives.explain,
            ``LegalRepresentatives.certified_free, ``LegalRepresentatives.personal_le,
            ``LegalRepresentatives.trustee_exempt, ``LegalRepresentatives.joint_le],
          uses := ["R274", "R388"] },
        { id := "R547", kind := .law, title := "Corporations and dividends exempt from Part IV: 186.1, 186.2, Regulations 6703 and 6704", citation := "ITA 186.1; 186.2; ITR 6703, 6704"
          statement := "No Part IV tax is payable by a corporation bankrupt at any time in the year, or one that was throughout " ++
            "the year a bank, trust company, insurer, prescribed labour-sponsored venture capital or investment " ++
            "contract corporation, non-resident-owned investment corporation or exchange-member securities dealer; " ++
            "and dividends a prescribed venture capital corporation receives from a prescribed qualifying corporation " ++
            "(its shares a qualifying investment under the provincial statute when acquired) are not taxable " ++
            "dividends for 186(1). Proven: a bankrupt or exempt corporation pays no Part IV tax, any other pays it as " ++
            "computed, and the dividends counted never exceed those received."
          lean := [``PartIVExemptions.Status, ``PartIVExemptions.Facts, ``PartIVExemptions.exempt,
            ``PartIVExemptions.partIVTax, ``PartIVExemptions.Dividend, ``PartIVExemptions.Dividend.excluded,
            ``PartIVExemptions.counted, ``PartIVExemptions.explain, ``PartIVExemptions.bankrupt_free,
            ``PartIVExemptions.status_free, ``PartIVExemptions.otherwise, ``PartIVExemptions.counted_le],
          uses := ["R45", "R421", "R544"] },
        { id := "R548", kind := .law, title := "Canadian renewable and conservation expense: Regulations 1219 and 8200.1, 66.1(6) CEE (g.1)", citation := "ITR 1219; 8200.1; ITA 66.1(6) \"Canadian exploration expense\" (g.1)"
          statement := "An arm's length expense of developing a project at least half of whose expected depreciable property is " ++
            "in Class 43.1 or 43.2 (prescribed energy conservation property) is Canadian renewable and conservation " ++
            "expense, and so Canadian exploration expense: including service connections, temporary access roads, " ++
            "access rights, clearing, process engineering, wells, test wind turbines and geothermal drilling, but not " ++
            "financing, land, landscaping, non-resident payees, depreciable or inventory cost, research, development " ++
            "or oil and gas expenses, anything after the project's first use, administration or construction soft " ++
            "costs, except as each kind allows; a wind turbine only as a test turbine, and geothermal only in " ++
            "environmental compliance. Proven: nothing for a project under half clean or a non-arm's length payee, " ++
            "financing never, geothermal not out of compliance, and the CEE addition within the expenses."
          lean := [``RenewableConservation.Project, ``RenewableConservation.Project.qualifies,
            ``RenewableConservation.Project.geothermal, ``RenewableConservation.Turbine,
            ``RenewableConservation.Turbine.capacityOk, ``RenewableConservation.Turbine.isTest,
            ``RenewableConservation.Kind, ``RenewableConservation.Exclusion,
            ``RenewableConservation.Kind.overrides, ``RenewableConservation.Expense,
            ``RenewableConservation.kindOk, ``RenewableConservation.excluded, ``RenewableConservation.isCrce,
            ``RenewableConservation.ceeAddition, ``RenewableConservation.explain,
            ``RenewableConservation.needs_clean, ``RenewableConservation.needs_arms_length,
            ``RenewableConservation.financing_excluded, ``RenewableConservation.geothermal_compliance,
            ``RenewableConservation.addition_le],
          uses := ["R502"] },
        { id := "R549", kind := .law, title := "Shares for a business, replaced shares, resource property from exempt persons, Part IV.1 partnerships, flow-through thresholds on rollovers, the bank affiliate deduction and non-residents' years: 38.1, 54.2, 66.6, 125.21, 128.3, 187.4, 250.1", citation := "ITA 38.1; 54.2; 66.6; 125.21; 128.3; 187.4; 250.1"
          statement := "Shares received for all or substantially all of an active business's assets are capital property; shares " ++
            "exchanged under 51, 85.1, 86 or 87 stay the same share for the emigrant rules; a corporation acquiring " ++
            "all the resource properties of a tax-exempt person inherits no successor deductions; a partnership's " ++
            "dividends and shares are attributed to members for Part IV.1 by their share of the dividends; on a " ++
            "rollover of flow-through class property to a non-arm's length person or in a gifting arrangement, the " ++
            "unused exemption threshold moves proportionately, and is re-added on listed shares received; an eligible " ++
            "Canadian bank deducts Part XIII tax on upstream deposit interest not creditable abroad; and a " ++
            "non-resident's year is fixed as a resident's. Proven: the deemings hold only on their conditions, a " ++
            "member's dividends and shares stay within the partnership's, the threshold moved stays within the " ++
            "transferor's unused threshold, and the bank deduction within the Part XIII tax."
          lean := [``ResidualCorporateRules.sharesAreCapital, ``ResidualCorporateRules.Exchange,
            ``ResidualCorporateRules.sameShare, ``ResidualCorporateRules.successorRulesApply,
            ``ResidualCorporateRules.PartnershipShares,
            ``ResidualCorporateRules.PartnershipShares.memberDividends,
            ``ResidualCorporateRules.PartnershipShares.memberOwns, ``ResidualCorporateRules.ThresholdTransfer,
            ``ResidualCorporateRules.ThresholdTransfer.amount,
            ``ResidualCorporateRules.ThresholdTransfer.moved,
            ``ResidualCorporateRules.ThresholdTransfer.readded,
            ``ResidualCorporateRules.bankAffiliateDeduction, ``ResidualCorporateRules.nonResidentYearEnd,
            ``ResidualCorporateRules.explain, ``ResidualCorporateRules.part_only,
            ``ResidualCorporateRules.exempt_vendor, ``ResidualCorporateRules.member_le,
            ``ResidualCorporateRules.moved_le, ``ResidualCorporateRules.bank_le],
          uses := ["R157", "R290", "R426", "R293"] },
        { id := "R550", kind := .law, title := "When a debt is settled, and whose debt it is: foreign currency debts, guarantor payments, partnership, joint and estate debts: 80(2)(a), (k), (l), (n) to (p)", citation := "ITA 80(2)(a), (k), (l), (n), (o), (p)"
          statement := "A debt is settled when it is settled or extinguished, not when it passes by bequest or inheritance or is " ++
            "converted into an excluded security share; a foreign currency debt's forgiven amount is computed at the " ++
            "exchange rate on issue; a payment on the principal that leaves the debtor owing the payer (a guarantor) " ++
            "creates a commercial obligation issued when and as the original was; a partner's debt treated under its " ++
            "terms as the partnership's is the partnership's, except that a co-debtor released alone settles its own " ++
            "reasonable share then and never later; and a deceased individual's debt the estate is liable for is the " ++
            "estate's. Proven: a bequest is no settlement, the rate at settlement never changes the forgiven amount, " ++
            "the new obligation keeps the original's issue, a partnership debt is the partnership's unless a " ++
            "co-debtor is released alone, and the parts settled now and left for others make up the whole."
          lean := [``SettlementRules.Ending, ``SettlementRules.Ending.settled,
            ``SettlementRules.ForeignObligation, ``SettlementRules.ForeignObligation.forgiven,
            ``SettlementRules.Obligation, ``SettlementRules.reimbursement, ``SettlementRules.Facts,
            ``SettlementRules.Issuer, ``SettlementRules.person, ``SettlementRules.issuer,
            ``SettlementRules.settledNow, ``SettlementRules.leftForOthers, ``SettlementRules.explain,
            ``SettlementRules.bequest_not_settled, ``SettlementRules.rate_at_issue,
            ``SettlementRules.reimbursement_same_issue, ``SettlementRules.partnership_issues,
            ``SettlementRules.released_alone_own, ``SettlementRules.split_whole,
            ``SettlementRules.explain_sound],
          uses := ["R137"] },
        { id := "R551", kind := .law, title := "Derivatives, suspended losses, Part VI.2, insurers and mark-to-market shares on an amalgamation or a winding-up: 87(2)(e.41), (e.42), (g.3), (xx), 88(1)(g) to (j)", citation := "ITA 87(2)(e.41), (e.42), (g.3), (xx); 88(1)(g), (h), (i), (j)"
          statement := "On an amalgamation, a predecessor's eligible derivatives marked under 10.1(6) are reacquired by the new " ++
            "corporation at their value just before; the new corporation continues each predecessor for the 10.1(7) " ++
            "transition, for losses suspended under 13(21.2), 18(15) and 40(3.4) on property the predecessor disposed " ++
            "of, and for Part VI.2 (and the parent the subsidiary, on an 88(1) winding-up). On an 88(1) winding-up of " ++
            "an insurer, the parent continues it for the insurance provisions and each has an extra year ending just " ++
            "before the transfer; the parent continues the subsidiary for 112(5) to (5.4) and mark-to-market " ++
            "property; and the subsidiary's year ends, for 142.5(2) and 10.1(6), just before the property is " ++
            "distributed. Proven: an amalgamation continues the predecessor for all three, only an insurer is " ++
            "continued for the insurance provisions, the marks before and after add up to the whole change, a " ++
            "suspended loss is continued or released but never lost, and the subsidiary's holding period counts."
          lean := [``ContinuityDeemings.Reorg, ``ContinuityDeemings.Purpose,
            ``ContinuityDeemings.continuation, ``ContinuityDeemings.newCarried,
            ``ContinuityDeemings.windUpMark, ``ContinuityDeemings.inheritedOnDisposition,
            ``ContinuityDeemings.Suspended, ``ContinuityDeemings.Suspended.continued,
            ``ContinuityDeemings.Suspended.released, ``ContinuityDeemings.insurerExtraYears,
            ``ContinuityDeemings.DistributedShare, ``ContinuityDeemings.DistributedShare.heldDays,
            ``ContinuityDeemings.DistributedShare.dividends, ``ContinuityDeemings.DistributedShare.shortHeld,
            ``ContinuityDeemings.explain, ``ContinuityDeemings.amalgamation_continues,
            ``ContinuityDeemings.insurer_only, ``ContinuityDeemings.no_gain_lost,
            ``ContinuityDeemings.wind_up_adds, ``ContinuityDeemings.loss_kept,
            ``ContinuityDeemings.held_counts, ``ContinuityDeemings.explain_sound],
          uses := ["R331", "R6", "R111", "R190", "R419"] },
        { id := "R552", kind := .law, title := "The adjusted cost base of a share: contributions of capital, a specified shareholder's land costs, valuation costs, dividends, returns of paid-up capital and foreign affiliate deductions: 53(1)(c), (d.3), (n), 53(2)(a), (b), (f.1)", citation := "ITA 53(1)(c), (d.3), (n); 53(2)(a), (b), (f.1)"
          statement := "A share's cost base adds a contribution of capital (not a loan, a foreign affiliate share transfer or a " ++
            "section 85 transfer), less any benefit to a related person, in the proportion the share's increase in " ++
            "value is of the increase in all the contributor's shares; a specified shareholder's non-deductible land " ++
            "and building costs of the corporation; and valuation costs. It deducts, for a resident corporation's " ++
            "share, dividends that are neither taxable nor elected capital dividends, returns of paid-up capital not " ++
            "deemed dividends, and amounts 84(8) keeps from being 84(2) dividends; for a foreign affiliate's share, " ++
            "the section 92 deductions and returns of capital before August 20, 2011 or qualifying ones after; for " ++
            "any other non-resident's share, every return of capital; and for a joint exploration corporation, the " ++
            "agreed portion of a contribution. Proven: a loan or rollover adds nothing, a contribution adds no more " ++
            "than its amount, a late non-qualifying foreign return reduces nothing, and the base and the 40(3) gain " ++
            "together account for every addition and deduction."
          lean := [``ShareCostBase.ContributionKind, ``ShareCostBase.Contribution,
            ``ShareCostBase.Contribution.added, ``ShareCostBase.Contribution.deducted,
            ``ShareCostBase.PucReturn, ``ShareCostBase.Issuer, ``ShareCostBase.PucReturn.deducted,
            ``ShareCostBase.Share, ``ShareCostBase.Share.additions, ``ShareCostBase.Share.deductions,
            ``ShareCostBase.Share.negativeGain, ``ShareCostBase.Share.adjustedCostBase,
            ``ShareCostBase.explain, ``ShareCostBase.not_capital_nothing, ``ShareCostBase.added_le,
            ``ShareCostBase.late_unqualified, ``ShareCostBase.accounts, ``ShareCostBase.explain_sound],
          uses := ["R31", "R54", "R173", "R312"] },
        { id := "R553", kind := .law, title := "Sorting active business income for the small business deduction: specified corporate income, specified farming or fishing income and income from an active business: 125(7), 125(1)(a)(i)(B)", citation := "ITA 125(7) \"specified corporate income\" (a)(i), \"specified farming or fishing income\", \"income of the corporation for the year from an active business\"; 125(1)(a)(i)(B)"
          statement := "A corporation's income from providing services or property to a private corporation in which it, a " ++
            "shareholder or a non-arm's length person holds an interest is specified corporate income, out of its own " ++
            "active business income, unless all or substantially all of its active business income is from arm's " ++
            "length customers (not counting that private corporation or partnerships with non-arm's length " ++
            "interests); income from selling its farm products or fish catches to an arm's length corporation is " ++
            "excluded. Active business income excludes Canadian property income and includes 12(10.2) amounts. " ++
            "Proven: with mostly arm's length customers nothing is caught, specified farming or fishing income never " ++
            "is, what is caught never exceeds the sales, and the two parts make up the whole."
          lean := [``SpecifiedCorporateIncome.Customer, ``SpecifiedCorporateIncome.Sale,
            ``SpecifiedCorporateIncome.Sale.specifiedFarming,
            ``SpecifiedCorporateIncome.Sale.toInterestedPrivate,
            ``SpecifiedCorporateIncome.Sale.armsLengthCustomer, ``SpecifiedCorporateIncome.Facts,
            ``SpecifiedCorporateIncome.total, ``SpecifiedCorporateIncome.armsLengthIncome,
            ``SpecifiedCorporateIncome.mostlyArmsLength, ``SpecifiedCorporateIncome.servicesToPrivate,
            ``SpecifiedCorporateIncome.ownActiveIncome, ``SpecifiedCorporateIncome.sorted,
            ``SpecifiedCorporateIncome.explain, ``SpecifiedCorporateIncome.arms_length_none,
            ``SpecifiedCorporateIncome.farming_excluded, ``SpecifiedCorporateIncome.services_le,
            ``SpecifiedCorporateIncome.split_whole, ``SpecifiedCorporateIncome.explain_sound],
          uses := ["R136"] },
        { id := "R554", kind := .law, title := "The refundable portion of Part I tax with foreign tax credits, and foreign investment income: 129(4) \"non-eligible refundable dividend tax on hand\" (a), \"foreign investment income\"", citation := "ITA 129(4) \"non-eligible refundable dividend tax on hand\" (a), \"foreign investment income\""
          statement := "For a CCPC (or a substantive CCPC), the refundable portion of Part I tax is the least of 30⅔% of " ++
            "aggregate investment income less the 126(1) foreign tax deduction in excess of 8% of foreign investment " ++
            "income; 30⅔% of taxable income less the small business amount, 100/38⅔ of the 126(1) deduction and the " ++
            "relevant factor times the 126(2) deduction; and the Part I tax. Foreign investment income is aggregate " ++
            "investment income from foreign sources, without net capital loss deductions. Proven: with no credits the " ++
            "account is the one RefundableTax computes, foreign tax within 8% takes nothing off the first amount, and " ++
            "the refundable portion never exceeds the Part I tax."
          lean := [``RefundablePortion.ForeignSources, ``RefundablePortion.ForeignSources.income,
            ``RefundablePortion.Credits, ``RefundablePortion.Credits.excess, ``RefundablePortion.paraI,
            ``RefundablePortion.paraII, ``RefundablePortion.refundable,
            ``RefundablePortion.nonEligibleAccount, ``RefundablePortion.explain,
            ``RefundablePortion.no_credits, ``RefundablePortion.within_eight,
            ``RefundablePortion.refundable_le, ``RefundablePortion.explain_sound],
          uses := ["R45"] },
        { id := "R555", kind := .law, title := "Specified pre-regime losses and the adjusted taxable income add-backs for loss carryforwards, excluded leases and special purpose loss corporations: 18.2(1)", citation := "ITA 18.2(1) \"adjusted taxable income\" B (h), (i), \"specified pre-regime loss\", \"excluded lease\", \"special purpose loss corporation\""
          statement := "A deduction of a non-capital loss of another year adds back to adjusted taxable income the part " ++
            "attributable to the loss year's net interest and financing expenses and capital cost allowance (I × J ÷ " ++
            "K); for a loss of a year ending before February 4, 2022 that the taxpayer elects to treat as a specified " ++
            "pre-regime loss, 25% of the deduction is added back instead. A 16.1 lease, a lease of a year or less, or " ++
            "of property worth $25,000 or less or exempt property, is an excluded lease whose lease financing amounts " ++
            "are left out. A special purpose loss corporation meets all three conditions. Proven: a later loss cannot " ++
            "be elected on, (h) never adds back more than the deduction, a pre-regime loss adds back exactly a " ++
            "quarter, and an excluded lease counts for nothing."
          lean := [``EifelLossesAndLeases.LossClaim, ``EifelLossesAndLeases.LossClaim.preRegime,
            ``EifelLossesAndLeases.LossClaim.addition, ``EifelLossesAndLeases.totalAddition,
            ``EifelLossesAndLeases.Lease, ``EifelLossesAndLeases.Lease.excluded,
            ``EifelLossesAndLeases.Lease.counted, ``EifelLossesAndLeases.specialPurposeLossCorporation,
            ``EifelLossesAndLeases.explain, ``EifelLossesAndLeases.late_not_preregime,
            ``EifelLossesAndLeases.h_le, ``EifelLossesAndLeases.preregime_quarter,
            ``EifelLossesAndLeases.excluded_nothing, ``EifelLossesAndLeases.explain_sound],
          uses := ["R431", "R144"] },
        { id := "R556", kind := .law, title := "Non-qualifying countries and businesses of foreign affiliates, and specified persons or partnerships: 95(1), (1.1)", citation := "ITA 95(1) \"non-qualifying country\", \"non-qualifying business\", \"income from a non-qualifying business\", \"specified person or partnership\", \"lease obligation\", \"licensing of property\", 95(1.1)"
          statement := "A jurisdiction is a non-qualifying country if Canada has no treaty (signed or in force) with it, the " ++
            "Convention on Mutual Administrative Assistance is not in force for it (after February 2014), there is no " ++
            "tax information exchange agreement in force, and Canada approached it to negotiate one more than 60 " ++
            "months before (the British Virgin Islands are deemed to have one in force from January 1 to March 10, " ++
            "2014). A foreign affiliate's business carried on through a permanent establishment there (other than an " ++
            "investment business or a business 95(2) deems not active) is a non-qualifying business, and its income " ++
            "(other than from property) is not active business income. Proven: a treaty jurisdiction, one with the " ++
            "Convention in force after February 2014, and one never approached are never non-qualifying; an " ++
            "investment business is never a non-qualifying business; and the income never exceeds the business's."
          lean := [``NonQualifyingBusiness.Jurisdiction,
            ``NonQualifyingBusiness.Jurisdiction.approachedLongAgo,
            ``NonQualifyingBusiness.Jurisdiction.hasAgreement,
            ``NonQualifyingBusiness.Jurisdiction.nonQualifying, ``NonQualifyingBusiness.Kind,
            ``NonQualifyingBusiness.Business, ``NonQualifyingBusiness.Business.nonQualifying,
            ``NonQualifyingBusiness.Business.nonQualifyingIncome,
            ``NonQualifyingBusiness.Business.canBeActive, ``NonQualifyingBusiness.Relation,
            ``NonQualifyingBusiness.Relation.specified, ``NonQualifyingBusiness.explain,
            ``NonQualifyingBusiness.treaty_never, ``NonQualifyingBusiness.bvi_window,
            ``NonQualifyingBusiness.convention_enough, ``NonQualifyingBusiness.never_approached,
            ``NonQualifyingBusiness.investment_not, ``NonQualifyingBusiness.income_le,
            ``NonQualifyingBusiness.explain_sound],
          uses := ["R183"] },
        { id := "R557", kind := .law, title := "The amount and cost of a stock dividend, and a converted obligation: 248(1), 52(3), 51.1", citation := "ITA 248(1) \"amount\", \"stock dividend\"; 52(3); 51.1"
          statement := "The amount of a stock dividend is the increase in the payer's paid-up capital, or, where 112(2.1), " ++
            "(2.2), (2.4), 187.2, 187.3, 258(3) or (5) (or, for Part VI.1, 191.1) applies, the greater of that " ++
            "increase and the shares' value. An individual's shares received as a stock dividend cost the amount; " ++
            "another shareholder's cost the lesser of the amount and value less the 112(1) deduction outside safe " ++
            "income, plus the 55(2)(c) gain and the excess of the 55(2.3)(b) reduction; a stock dividend that is not " ++
            "a dividend adds nil; and any 15(1.1) inclusion is added. A convertible obligation exchanged under its " ++
            "terms for one of the same debtor and principal is disposed of, and the new one acquired, at its adjusted " ++
            "cost base. Proven: the amount is never less than the paid-up capital increase, and is that increase " ++
            "without a special rule; an individual's cost is the amount; a corporation whose deduction is within safe " ++
            "income takes the lesser of amount and value; and a 51.1 conversion gives no gain."
          lean := [``StockDividendCost.Context, ``StockDividendCost.StockDividend,
            ``StockDividendCost.StockDividend.amount, ``StockDividendCost.Shareholder,
            ``StockDividendCost.clauseA, ``StockDividendCost.clauseB, ``StockDividendCost.paraA,
            ``StockDividendCost.cost, ``StockDividendCost.explain, ``StockDividendCost.Conversion,
            ``StockDividendCost.Conversion.applies, ``StockDividendCost.Conversion.amount,
            ``StockDividendCost.Conversion.gain, ``StockDividendCost.ordinary_puc, ``StockDividendCost.puc_le,
            ``StockDividendCost.not_dividend, ``StockDividendCost.individual_amount,
            ``StockDividendCost.corporate_safe, ``StockDividendCost.clauseA_le,
            ``StockDividendCost.conversion_no_gain, ``StockDividendCost.explain_sound],
          uses := ["R54"] },
        { id := "R558", kind := .law, title := "The purposes for which an amalgamated corporation continues its predecessors: 87(2), (9)(a.1)-(a.5)", citation := "ITA 87(2)(d.1), (e.5), (g.1) to (g.8), (h.1), (j.1) to (j.97), (l.2) to (l.5), (m.1), (m.2), (o), (q), (s.1), (t), (u), (x), (y), (z.2), (bb) to (cc), (kk), (ll), (nn) to (uu); 87(9)(a.1)-(a.5)"
          statement := "Forty-one paragraphs of 87(2) deem the new corporation the same corporation as, and a continuation of, " ++
            "its predecessors for named provisions (contributed surplus under 84(1) by (y), the debt forgiveness " ++
            "terms by (h.1) and (l.21), Parts III, III.1 and VI.1 by (z.2) and (rr), and so on), (g.6) not where a " ++
            "main purpose is the 125.7 subsidy. For 112(3) to (4.22), a predecessor's dividends on a share and its " ++
            "period of ownership are the new corporation's (x); for 49(2), a predecessor's option expiring after is " ++
            "the new corporation's, with the grantee's arm's length standing (o); depreciable property keeps its " ++
            "actual cost and allowances (d.1); control of a corporation dates from the predecessor's acquisition for " ++
            "40(2)(h) (kk); and the predecessors' capital gains dividend, refundable and cumulative offset accounts " ++
            "are added (bb), (cc), (nn), (pp). On a triangular amalgamation, 87(9)(a.1) to (a.5) read the parent for " ++
            "the new corporation in 87(4.1) to (4.4), (5), (9)(c) and (10). Proven: (y) is the paragraph for 84(1), " ++
            "(rr) for 191.1(2) and (z.2) for Part III; the subsidy purpose defeats (g.6); the ownership period covers " ++
            "the predecessor's; an option's proceeds and standing carry over; and the carried-over accounts never " ++
            "exceed the predecessors' balances."
          lean := [``ContinuationPurposes.Deeming, ``ContinuationPurposes.table,
            ``ContinuationPurposes.paragraphsFor, ``ContinuationPurposes.continues,
            ``ContinuationPurposes.GrantedOption, ``ContinuationPurposes.GrantedOption.continued,
            ``ContinuationPurposes.HeldShare, ``ContinuationPurposes.HeldShare.days,
            ``ContinuationPurposes.HeldShare.deductible, ``ContinuationPurposes.HeldShare.other,
            ``ContinuationPurposes.Depreciable, ``ContinuationPurposes.Depreciable.continued,
            ``ContinuationPurposes.controlAcquired, ``ContinuationPurposes.triangular,
            ``ContinuationPurposes.triangularFor, ``ContinuationPurposes.Account,
            ``ContinuationPurposes.addition, ``ContinuationPurposes.explain,
            ``ContinuationPurposes.contributed_surplus, ``ContinuationPurposes.preferred_shares,
            ``ContinuationPurposes.triangular_options, ``ContinuationPurposes.subsidy_purpose,
            ``ContinuationPurposes.days_ge, ``ContinuationPurposes.option_kept,
            ``ContinuationPurposes.option_before, ``ContinuationPurposes.addition_le,
            ``ContinuationPurposes.explain_sound],
          uses := ["R111", "R63"] },
        { id := "R559", kind := .law, title := "Employer arrangements, tax under the Act, lending assets and the hybrid mismatch reversal: 18(1), 20(1), 12(1)", citation := "ITA 18(1)(n), (o.1)-(o.3), (s), (t); 20(1)(r), (s), (u), (nn), (oo), (pp), (yy); 12(1)(n.1)-(n.3), (z.3)"
          statement := "No deduction is made for a political contribution, salary deferral, retirement compensation arrangement " ++
            "or employee life and health trust outlays (except as 20(1)(oo), (pp), (r) and (s) permit), the " ++
            "write-down of an unsold loan of a lending or insurance business, or tax, interest and penalties under " ++
            "this Act (other than Part XII.2 and XII.6 tax) and interest under the Excise Tax Act and similar Acts. " ++
            "An employer deducts its arrangement contributions (not a series of payments and refunds), deferred " ++
            "amounts included in the employee's income, Part XII.6 tax and, where 18.4(4) denied a hybrid mismatch " ++
            "payment, the lesser of the denial not yet reversed and foreign ordinary income shown within 12 months; " ++
            "it includes benefit plan receipts over its unrecovered contributions and receipts from arrangements it " ++
            "deducted contributions to. Proven: Part XII.6 tax is not denied, other tax is; an arrangement for " ++
            "non-residents abroad is outside (o.1); the reversal never exceeds the remaining denial or the foreign " ++
            "income and is nil once fully reversed; the (n.1) inclusion never exceeds the receipts; and a series of " ++
            "refunds is never deductible."
          lean := [``EmployerArrangements.Outlay, ``EmployerArrangements.denial,
            ``EmployerArrangements.rcaDeduction, ``EmployerArrangements.Deferral,
            ``EmployerArrangements.deferralDeduction, ``EmployerArrangements.Reversal,
            ``EmployerArrangements.Reversal.deduction, ``EmployerArrangements.BenefitPlan,
            ``EmployerArrangements.BenefitPlan.inclusion, ``EmployerArrangements.forfeitedDeferral,
            ``EmployerArrangements.rcaReceipt, ``EmployerArrangements.explain,
            ``EmployerArrangements.partXII6, ``EmployerArrangements.abroad_outside,
            ``EmployerArrangements.reversal_le, ``EmployerArrangements.fully_reversed,
            ``EmployerArrangements.inclusion_le, ``EmployerArrangements.series_nothing,
            ``EmployerArrangements.explain_sound],
          uses := ["R186", "R137"] },
        { id := "R560", kind := .law, title := "A commercial obligation settled with new obligations of the debtor: 40(2)(e.2), (e.3), 53(1)(f.11), (f.12)", citation := "ITA 40(2)(e.2), (e.3); 53(1)(f.11), (f.12)"
          statement := "Where a debtor settles a commercial obligation partly with new commercial obligations it issues to the " ++
            "holder, the holder's loss is the loss otherwise times the part of the consideration that is not new " ++
            "obligations over all the consideration (not, for a foreign affiliate's surplus accounts, on its excluded " ++
            "property), and the reduction is added to the new obligations' adjusted cost base by principal amount. " ++
            "Where a related-party debt loss is nil under 40(2)(e.1) and neither 53(1)(f.1) nor (f.2) restores it, " ++
            "the acquirer (from a resident, taxable transferor) adds it to its cost. Proven: the loss never exceeds " ++
            "the loss otherwise, and with the reduction makes it up; settled wholly in new obligations, there is no " ++
            "loss; excluded property is unchanged; and (f.11) adds nothing where (f.1) applies."
          lean := [``ObligationExchange.Settlement, ``ObligationExchange.Settlement.applies,
            ``ObligationExchange.Settlement.loss, ``ObligationExchange.Settlement.reduction,
            ``ObligationExchange.Settlement.addition, ``ObligationExchange.Transfer,
            ``ObligationExchange.Transfer.addition, ``ObligationExchange.explain,
            ``ObligationExchange.loss_le, ``ObligationExchange.split_whole, ``ObligationExchange.all_new,
            ``ObligationExchange.excluded_unchanged, ``ObligationExchange.f1_first,
            ``ObligationExchange.explain_sound],
          uses := ["R10", "R137"] },
        { id := "R561", kind := .law, title := "Foreign accrual property losses and capital losses, and their carryover: Regulations 5903, 5903.1", citation := "ITR 5903, 5903.1"
          statement := "A controlled foreign affiliate's foreign accrual property loss for a year is D less the excesses of A " ++
            "over H, of B over E and F.1, C, and of A.1 and A.2 over G (nil where it is not controlled by a relevant " ++
            "person, and for the part a 5907(1.3) payment relates to); its foreign accrual capital loss is its " ++
            "allowable capital losses over E. The taxpayer designates portions of the losses of the 20 years before " ++
            "and 3 after a year as that year's F and F.1, oldest first, only from what remains, a relevant person's " ++
            "designation counting as its own. Proven: an uncontrolled affiliate has no loss; the property loss never " ++
            "exceeds D; a loss over 20 years old is outside the window; and the designation never exceeds the claim."
          lean := [``AccrualLossCarryover.offsets, ``AccrualLossCarryover.propertyLoss,
            ``AccrualLossCarryover.capitalLoss, ``AccrualLossCarryover.LossYear,
            ``AccrualLossCarryover.LossYear.designated, ``AccrualLossCarryover.LossYear.unused,
            ``AccrualLossCarryover.inWindow, ``AccrualLossCarryover.designate,
            ``AccrualLossCarryover.prescribed, ``AccrualLossCarryover.explain,
            ``AccrualLossCarryover.uncontrolled_nil, ``AccrualLossCarryover.propertyLoss_le,
            ``AccrualLossCarryover.old_outside, ``AccrualLossCarryover.prescribed_le,
            ``AccrualLossCarryover.explain_sound],
          uses := ["R173"] },
        { id := "R562", kind := .law, title := "Which Schedule II class common business property is in: Regulations Schedule II", citation := "ITR Schedule II, Classes 1, 3, 6, 8, 10, 10.1, 12, 13, 14, 14.1, 16, 17, 29, 39, 43 to 46, 50, 52 to 56"
          statement := "A building is in Class 1 (Class 3 if acquired before 1988), a light farm or footless building, fence, " ++
            "greenhouse or storage tank in Class 6, a parking area in Class 17, other tangible capital property in " ++
            "Class 8, a motor vehicle in Class 10, 10.1 (a passenger vehicle over the 7307(1) amount), 16, 54 or 55 " ++
            "(zero-emission), off-road zero-emission equipment in Class 56, a computer in Class 10, 45, 50 or 52 by " ++
            "date, data network equipment in Class 46, software and tools under $500 in Class 12, a leasehold in " ++
            "Class 13, a patent in Class 44, a limited licence in Class 14 and goodwill in Class 14.1; manufacturing " ++
            "use moves Class 8 property, storage tanks and, at some dates, lift trucks and computers into Class 29, " ++
            "39, 43 or 53. Proven: a building acquired after 1987 is in Class 1 and manufacturing never moves it; a " ++
            "zero-emission vehicle is in Class 54 or 55 whatever it cost; land is in no class; and every class " ++
            "assigned other than 13, 14, 29 and 39 has a 1100(1)(a) rate."
          lean := [``CommonClasses.Kind, ``CommonClasses.Property, ``CommonClasses.toolLimit,
            ``CommonClasses.computerClass, ``CommonClasses.vehicleClass, ``CommonClasses.baseClass,
            ``CommonClasses.manufacturingClass, ``CommonClasses.classOf, ``CommonClasses.rate,
            ``CommonClasses.explain, ``CommonClasses.building_class1, ``CommonClasses.zev_not_10_1,
            ``CommonClasses.land_none, ``CommonClasses.building_stays, ``CommonClasses.rated,
            ``CommonClasses.explain_sound],
          uses := ["R96", "R97"] },
        { id := "R563", kind := .law, title := "New purpose-built residential rentals and the Class 29 allowance: Regulations 1100(1)(a.4), (ta), 1101(1ac.1), 1104(2)", citation := "ITR 1100(1)(a.4), (ta); 1101(1ac.1); 1104(2)"
          statement := "A building in Canada with four or more self-contained units, or ten or more units, nearly all rented for " ++
            "28 days or more, is a purpose-built residential rental; it is new if built or converted from commercial " ++
            "property with work begun after April 15, 2024 and before 2031 and available before 2036. Each is a " ++
            "separate class, with an additional allowance of 6% of its undepreciated capital cost in a year it is new " ++
            "throughout. Class 29 is written off at 25%, 50% and 25% (designated property at 50% and 50%) under " ++
            "1100(1)(ta). Proven: nine rooms without private facilities do not qualify; work begun on or before April " ++
            "15, 2024 is not new; the rental allowance is at most 6%; and the Class 29 allowance never exceeds the " ++
            "class's undepreciated capital cost."
          lean := [``AdditionalAllowances.Rental, ``AdditionalAllowances.Rental.purposeBuilt,
            ``AdditionalAllowances.Rental.new, ``AdditionalAllowances.rentalAllowance,
            ``AdditionalAllowances.Class29Year, ``AdditionalAllowances.Class29Year.paraIA,
            ``AdditionalAllowances.Class29Year.paraIB, ``AdditionalAllowances.Class29Year.carried,
            ``AdditionalAllowances.Class29Year.paraIIB, ``AdditionalAllowances.Class29Year.maximum,
            ``AdditionalAllowances.explain, ``AdditionalAllowances.nine_bedsits,
            ``AdditionalAllowances.early_start, ``AdditionalAllowances.rental_le,
            ``AdditionalAllowances.maximum_le, ``AdditionalAllowances.explain_sound],
          uses := ["R96"] },
        { id := "R564", kind := .law, title := "What SR&ED expenditures do not qualify: Regulations 2900(2), (3), (11), 2902, 2903; ITA 37(8)(e)", citation := "ITR 2900(2), (3), (11); 2902; 2903; ITA 37(8)(e)"
          statement := "A prescribed expenditure, which is not a qualified expenditure, is general administration (salary of " ++
            "staff not all or substantially all on SR&ED unless directly attributable, legal and accounting fees, " ++
            "interest and financing costs, entertainment, advertising, conferences, dues and fines), upkeep not " ++
            "attributable to SR&ED, capital spent on property not dedicated to SR&ED, on qualified or used property, " ++
            "or on rights in SR&ED, research deducted as a gift, and whatever a non-government resident, or a " ++
            "non-resident deducting it in Canada, reimburses. A building counts only if it is a special-purpose clean " ++
            "building (displacement of at most 0.02 µm and the particle limits), and buildings, leaseholds and " ++
            "commissioning property are not shared-use equipment. Proven: the prescribed part never exceeds the " ++
            "expenditure; financing costs are always prescribed; a government reimbursement prescribes nothing; an " ++
            "ordinary building is never allowed; and the total is within the expenditures."
          lean := [``ResearchExclusions.Current, ``ResearchExclusions.Nature, ``ResearchExclusions.Payer,
            ``ResearchExclusions.Expenditure, ``ResearchExclusions.adminOrUpkeep, ``ResearchExclusions.wholly,
            ``ResearchExclusions.Payer.counts, ``ResearchExclusions.prescribed, ``ResearchExclusions.total,
            ``ResearchExclusions.Building, ``ResearchExclusions.Building.specialPurpose,
            ``ResearchExclusions.buildingAllowed, ``ResearchExclusions.sharedUseExcluded,
            ``ResearchExclusions.explain, ``ResearchExclusions.prescribed_le,
            ``ResearchExclusions.financing_prescribed, ``ResearchExclusions.government_not_prescribed,
            ``ResearchExclusions.ordinary_building, ``ResearchExclusions.total_le,
            ``ResearchExclusions.explain_sound],
          uses := ["R233"] },
        { id := "R565", kind := .law, title := "Clean energy generation and conservation equipment: Regulations Schedule II, Classes 43.1 and 43.2", citation := "ITR Schedule II, Classes 43.1, 43.2"
          statement := "Equipment that is not reconditioned, is in Canada (or its exclusive economic zone for wind and tidal), " ++
            "is for Canadian use and is new (or bought within five years from someone who had it in Class 34, 43.1 or " ++
            "43.2, at the same site) is in Class 43.1 if it is cogeneration on waste or fossil fuel at most 25% " ++
            "fossil passing the 11,000 BTU heat rate test over 3 MW, thermal waste generation, or one of the " ++
            "paragraph (d) kinds, with hydro limited to 15 MW (1994 to 2001) or 50 MW, chargers over 10 kW and more " ++
            "than 75% dedicated, and storage from clean sources or over 50% efficient; acquired after February 22, " ++
            "2005 and before 2025 and new to the classes it is in Class 43.2, chargers needing 90 kW and storage a " ++
            "clean source. Proven: nothing acquired after 2024 is in Class 43.2; reconditioned equipment, hydro over " ++
            "50 MW after 2001 and chargers of 10 kW or less are in neither class."
          lean := [``CleanEnergyClasses.Kind, ``CleanEnergyClasses.Kind.paragraphD,
            ``CleanEnergyClasses.Equipment, ``CleanEnergyClasses.Equipment.heatRate,
            ``CleanEnergyClasses.Equipment.common, ``CleanEnergyClasses.hydroLimit,
            ``CleanEnergyClasses.Equipment.specific, ``CleanEnergyClasses.Equipment.stricter,
            ``CleanEnergyClasses.Equipment.class43_1, ``CleanEnergyClasses.Equipment.classOf,
            ``CleanEnergyClasses.explain, ``CleanEnergyClasses.late_not_43_2,
            ``CleanEnergyClasses.reconditioned_none, ``CleanEnergyClasses.large_hydro,
            ``CleanEnergyClasses.slow_charger, ``CleanEnergyClasses.explain_sound],
          uses := ["R96", "R200"] },
        { id := "R566", kind := .law, title := "Vessels, aircraft, earth-moving equipment, cables, electrical and pipeline property: Regulations Schedule II", citation := "ITR Schedule II, Classes 1, 2, 3, 7, 8, 9, 17, 22, 38, 42, 47, 48, 49, 51"
          statement := "A vessel is in Class 7, an aircraft in Class 9, earth-moving equipment in Class 22 (before 1988) or 38, " ++
            "fibre-optic cable in Class 42 and other telecom cable in Class 42 if new after February 22, 2005 (else " ++
            "Class 3); a generator in Class 8 if small, portable or auxiliary, else Class 17 if new after February " ++
            "27, 2000, a combustion turbine in Class 48 if new after February 22, 2005; electrical transmission " ++
            "equipment in Class 47, oil and gas transmission pipelines in Class 49 and their compressors in Class 7 " ++
            "from February 23, 2005, carbon dioxide pipelines in Class 49 and compressors in Class 7 from February " ++
            "26, 2008, gas distribution pipelines in Class 51 from March 19, 2007, and otherwise utility plant in " ++
            "Class 1 (Class 2 before 1988). Proven: earth-moving equipment after 1987 is in Class 38; fibre is always " ++
            "in Class 42; small generators are always in Class 8; and transmission equipment is only ever in Class " ++
            "47, 1 or 2."
          lean := [``InfrastructureClasses.Kind, ``InfrastructureClasses.Property,
            ``InfrastructureClasses.utility, ``InfrastructureClasses.classOf, ``InfrastructureClasses.rate,
            ``InfrastructureClasses.explain, ``InfrastructureClasses.earthMover_38,
            ``InfrastructureClasses.fibre_42, ``InfrastructureClasses.small_generator,
            ``InfrastructureClasses.transmission_classes, ``InfrastructureClasses.explain_sound],
          uses := ["R96"] },
        { id := "R567", kind := .law, title := "Capital property owned before 1972: Income Tax Application Rules 20(1), 24 and 26", citation := "ITAR 20(1)(a), (b); 24; 26(3)-(5.2), (7), (11), (13), (21), (24)-(28)"
          statement := "The cost of capital property owned since 1971 is the median of its actual cost, its value on valuation " ++
            "day (December 22, 1971 for public securities, at least the prescribed price, and December 31 otherwise) " ++
            "and its adjusted proceeds, so that proceeds between the first two give neither gain nor loss; an " ++
            "individual may elect valuation day value instead. A non-arm's length successor, including on an " ++
            "amalgamation or a section 85 transfer, keeps the original owner's position plus the net gains realized " ++
            "in between; and amalgamations, 51, 51.1, 85.1 and 86 exchanges for new shares alone keep the pre-1972 " ++
            "status. A depreciable property owned since 1971 leaves the gain accrued before 1972 out of its proceeds. " ++
            "Proven: the median lies between actual cost and valuation day value and equals any repeated amount; " ++
            "adjusted proceeds within that zone are the cost, giving no gain or loss; an elected cost is the " ++
            "valuation day value; and the depreciable property rule never increases proceeds."
          lean := [``ValuationDay.valuationDay, ``ValuationDay.median, ``ValuationDay.Holding,
            ``ValuationDay.Holding.actualCost, ``ValuationDay.Holding.vDay,
            ``ValuationDay.Holding.adjustedProceeds, ``ValuationDay.Holding.deemedCost,
            ``ValuationDay.Holding.acb, ``ValuationDay.Holding.gain, ``ValuationDay.Successor,
            ``ValuationDay.Successor.deemedCost, ``ValuationDay.nonArmsLength, ``ValuationDay.Exchange,
            ``ValuationDay.continues, ``ValuationDay.explain, ``ValuationDay.median_between,
            ``ValuationDay.median_same, ``ValuationDay.tax_free_zone, ``ValuationDay.no_gain_in_zone,
            ``ValuationDay.elected_vday, ``ValuationDay.depreciableProceeds, ``ValuationDay.depreciable_le,
            ``ValuationDay.explain_sound],
          uses := ["R27", "R184"] },
        { id := "R568", kind := .law, title := "Reading Canada's tax treaties: Income Tax Conventions Interpretation Act 3, 4, 4.1 to 4.3, 5, 6.2, 6.3", citation := "ITCIA 3; 4; 4.1; 4.2; 4.3; 5; 6.2; 6.3"
          statement := "A treaty term not fully defined, or defined by reference to Canadian law, takes its current Income Tax " ++
            "Act meaning unless the context requires otherwise. A permanent establishment's profits include what a " ++
            "Canadian resident would include (unless the treaty expressly excludes it) and exclude what such a " ++
            "resident could not deduct (unless the competent authorities agree). GAAR applies to treaty benefits; " ++
            "prescribed stock exchanges are designated ones; a 94(3) trust is resident in Canada and a partnership " ++
            "with a Canadian member is not resident in the other state; resource rights and production royalties are " ++
            "immovable property in Canada; and gains on taxable Canadian property arise in Canada unless the treaty " ++
            "expressly says otherwise. Proven: an undefined term takes the current meaning; a non-deductible expense " ++
            "never reduces profits without an agreement; a 94(3) trust is never resident in the other state; and " ++
            "resource royalties are immovable property."
          lean := [``TreatyInterpretation.Source, ``TreatyInterpretation.meaning, ``TreatyInterpretation.Item,
            ``TreatyInterpretation.Item.counts, ``TreatyInterpretation.profits,
            ``TreatyInterpretation.gaarApplies, ``TreatyInterpretation.immovable,
            ``TreatyInterpretation.residentOfOtherState, ``TreatyInterpretation.arisesInCanada,
            ``TreatyInterpretation.explain, ``TreatyInterpretation.undefined_current,
            ``TreatyInterpretation.nondeductible_ignored, ``TreatyInterpretation.deemed_trust,
            ``TreatyInterpretation.royalty_immovable, ``TreatyInterpretation.explain_sound],
          uses := ["R177", "R498"] },
        { id := "R569", kind := .law, title := "Accredited productions for the film or video production services credit: Regulation 9300", citation := "ITR 9300(1), (1.1), (2)"
          statement := "A production is accredited for the 125.5 production services credit if more than $1,000,000 of " ++
            "expenditures included in its cost are made in the 24 months after principal filming or taping begins (36 " ++
            "months for productions with Canadian labour expenditure in taxation years ending in 2020 or 2021), or if " ++
            "it is an episode of a series of two or more episodes, or a pilot, with more than $100,000 (under 30 " ++
            "minutes) or $200,000 (otherwise) in that period; news, talk shows, games and contests, sports, galas and " ++
            "awards, fundraising, reality television, pornography, advertising and industrial, corporate or " ++
            "institutional productions are never accredited. Proven: an excluded genre is never accredited; a single " ++
            "production at or below $1,000,000 is not; a lone episode needs the $1,000,000 floor; the window is 24 or " ++
            "36 months; and a production that is not accredited earns no credit."
          lean := [``AccreditedProduction.Genre, ``AccreditedProduction.Genre.excluded,
            ``AccreditedProduction.Format, ``AccreditedProduction.Expenditure,
            ``AccreditedProduction.Production, ``AccreditedProduction.Production.windowMonths,
            ``AccreditedProduction.Production.windowEnd, ``AccreditedProduction.Production.spent,
            ``AccreditedProduction.episodeFloor, ``AccreditedProduction.Production.paraA,
            ``AccreditedProduction.Production.paraB, ``AccreditedProduction.Production.accredited,
            ``AccreditedProduction.credit, ``AccreditedProduction.explain,
            ``AccreditedProduction.excluded_never, ``AccreditedProduction.single_floor,
            ``AccreditedProduction.lone_episode, ``AccreditedProduction.window_cases,
            ``AccreditedProduction.credit_nil, ``AccreditedProduction.explain_sound],
          uses := ["R199", "R378"] },
        { id := "R570", kind := .law, title := "Mortgages that rank ahead of the deemed trust for source deductions: 227(4.2), (4.3) and Regulation 2201", citation := "ITA 227(4.2), (4.3); ITR 2201(1) to (3)"
          statement := "The deemed trust for unremitted source deductions takes priority over every security interest except a " ++
            "prescribed one: the part of a mortgage on land or a building (or its insurance or expropriation " ++
            "proceeds) registered before the amount was deemed held in trust, limited, for failures after 1999, to " ++
            "the obligation outstanding at the failure less the value of the creditor's other security (guarantees, " ++
            "set-off) and amounts applied on the obligation afterward while trust amounts remain unpaid. Statutory " ++
            "liens, assignments of rents and removable equipment or fixtures never qualify. The proceeds of the " ++
            "mortgaged property go first to the prescribed interest, then to the Crown, then to the rest of the " ++
            "creditor's claim. Proven: a mortgage registered on or after the trust arose, or over anything but land " ++
            "or buildings, is never prescribed; the prescribed amount never exceeds the obligation; and the proceeds " ++
            "are fully accounted for."
          lean := [``PrescribedSecurityInterest.Charge, ``PrescribedSecurityInterest.Mortgage,
            ``PrescribedSecurityInterest.Mortgage.qualifies, ``PrescribedSecurityInterest.Mortgage.prescribed,
            ``PrescribedSecurityInterest.distribute, ``PrescribedSecurityInterest.explain,
            ``PrescribedSecurityInterest.late_registration, ``PrescribedSecurityInterest.not_land,
            ``PrescribedSecurityInterest.prescribed_le, ``PrescribedSecurityInterest.distribute_sums,
            ``PrescribedSecurityInterest.explain_sound],
          uses := ["R363"] },
        { id := "R571", kind := .law, title := "Convertible and amended specified debt obligations: Regulation 9103", citation := "ITR 9103(1), (3), (4)"
          statement := "For a financial institution's accrual of the return on a specified debt obligation, a right to exchange " ++
            "it for shares of the debtor or a related corporation is disregarded, unless 5% or more of the cost is " ++
            "attributable to it, in which case that part comes off the cost. When the terms are amended to change " ++
            "later payments, the accrual is redetermined so that the new payments less the balance at the amendment " ++
            "are spread over the remaining years. For an obligation held when the institution rules first applied, " ++
            "amounts already included in income are not included again, and pre-initial-year interest that would " ++
            "otherwise escape income is included less the cost attributable to it. Proven: a right under 5% leaves " ++
            "the cost unchanged; the cost never rises; after an amendment, the return accrued before plus the return " ++
            "remaining equals the total return on all payments; and the pre-initial-year inclusion never exceeds the " ++
            "interest."
          lean := [``ConvertibleObligations.costFor9102, ``ConvertibleObligations.disregarded,
            ``ConvertibleObligations.remainingReturn, ``ConvertibleObligations.balanceAt,
            ``ConvertibleObligations.initialYearReturn, ``ConvertibleObligations.preInitialInterest,
            ``ConvertibleObligations.explain, ``ConvertibleObligations.small_right,
            ``ConvertibleObligations.cost_le, ``ConvertibleObligations.amended_total,
            ``ConvertibleObligations.pre_initial_le, ``ConvertibleObligations.explain_sound],
          uses := ["R242"] },
        { id := "R572", kind := .law, title := "Prescribed shares for the stock option deduction: Regulation 6204", citation := "ITR 6204(1) to (4)"
          statement := "An employee's share qualifies for the 110(1)(d) deduction only if it is a prescribed share: its dividend " ++
            "and liquidation entitlements are neither capped nor fixed (entitlements that follow another qualifying " ++
            "share are not), it converts only into prescribed shares, the holder cannot force a redemption, no one " ++
            "must reduce its paid-up capital, no one may acquire it for more than its value, no redemption or paid-up " ++
            "capital reduction is expected within two years except on a wholly-owned amalgamation, an 88(1) " ++
            "winding-up, an 84(2) distribution or a conversion into a prescribed share, and no change to its terms is " ++
            "expected within two years. A put or call is disregarded if the holder deals at arm's length, it protects " ++
            "against loss at no more than cost or gives a market at no more than value, and no part of the price " ++
            "follows the corporation's profits. Proven: capped dividends, an unprotected put, or an unpermitted " ++
            "expected redemption each defeat prescribed status; a plain common share is prescribed; and without a " ++
            "prescribed share 110(1)(d) does not apply."
          lean := [``PrescribedEmployeeShare.Entitlement, ``PrescribedEmployeeShare.Entitlement.ok,
            ``PrescribedEmployeeShare.Conversion, ``PrescribedEmployeeShare.Expected,
            ``PrescribedEmployeeShare.Expected.ok, ``PrescribedEmployeeShare.Protection,
            ``PrescribedEmployeeShare.Protection.disregarded, ``PrescribedEmployeeShare.Share,
            ``PrescribedEmployeeShare.Share.rightsDisregarded, ``PrescribedEmployeeShare.Share.termsOk,
            ``PrescribedEmployeeShare.Share.prescribed, ``PrescribedEmployeeShare.withShare,
            ``PrescribedEmployeeShare.explain, ``PrescribedEmployeeShare.capped_dividends,
            ``PrescribedEmployeeShare.retractable_needs_protection,
            ``PrescribedEmployeeShare.expected_redemption, ``PrescribedEmployeeShare.common_prescribed,
            ``PrescribedEmployeeShare.no_d, ``PrescribedEmployeeShare.explain_sound],
          uses := ["R68"] },
        { id := "R573", kind := .law, title := "Salaries for services to related corporations, and loans and deposits of banks and federal credit unions: Regulations 402.1, 404(2) to (4), 404.1", citation := "ITR 402.1(1) to (5); 404(2) to (4); 404.1"
          statement := "For allocating taxable income among provinces, the salary of an employee of a non-arm's length employer " ++
            "(or of an arm's length one, where the Minister finds an arrangement to reduce provincial tax) for a " ++
            "service in a province where the corporation has an establishment, performed in the normal course of " ++
            "employment, in the corporation's ordinary business and of a type its own employees would perform, is " ++
            "deemed paid by the corporation to an employee of its establishment in that province, unless already in " ++
            "its wages; the employer deducts it from its own. A bank's or federal credit union's loans and deposits " ++
            "for the year are 1/12 of the month-end amounts, without bonds, stocks, debentures, items in transit and " ++
            "federal Crown deposits, and a federal credit union allocates as a bank. Proven: moving salaries never " ++
            "changes gross revenue; an arm's length service is deemed only on the Minister's finding; no salary " ++
            "already included is added again; and a federal credit union never allocates more than its taxable " ++
            "income."
          lean := [``ServiceSalaries.Service, ``ServiceSalaries.Service.deemed, ``ServiceSalaries.adjustWages,
            ``ServiceSalaries.corporation, ``ServiceSalaries.employer, ``ServiceSalaries.deemedTotal,
            ``ServiceSalaries.MonthEnd, ``ServiceSalaries.yearAmount, ``ServiceSalaries.federalCreditUnion,
            ``ServiceSalaries.explain, ``ServiceSalaries.adjust_revenue, ``ServiceSalaries.arms_length,
            ``ServiceSalaries.no_double, ``ServiceSalaries.credit_union_le, ``ServiceSalaries.explain_sound],
          uses := ["R278"] },
        { id := "R574", kind := .law, title := "A foreign affiliate's active business earnings and their adjustment: Regulation 5907(1) \"earnings\" and 5907(2)", citation := "ITR 5907(1) \"earnings\" (a); 5907(2)(a) to (l)"
          statement := "A foreign affiliate's active business earnings are computed under the tax law of its country of " ++
            "residence if that law requires a computation, otherwise under the law of the country where the business " ++
            "is carried on, otherwise under Part I as if it were Canadian. To that amount are added the income tax, " ++
            "excess write-offs (established by the taxpayer), FAPI losses, capital losses and losses of other years " ++
            "deducted in it, revenue from the business the law does not tax (unless rolled over to a designated " ++
            "person) and government assistance; and from it are taken the tax refunds, capital gains and FAPI amounts " ++
            "included, outlays to earn it the law will not deduct or that relate to the added revenue (not capital " ++
            "expenditures other than interest, income tax, or designated-person loss deferrals), assistance repaid " ++
            "and reversed designated-person amounts. Proven: residence-country law governs when it requires a " ++
            "computation; write-offs after the adjustment never exceed the unclaimed cost; capital outlays and income " ++
            "tax are never taken out; rolled-over revenue is never added; and earnings do not depend on whether the " ++
            "foreign law deducts its income tax."
          lean := [``AffiliateEarnings.Basis, ``AffiliateEarnings.basis, ``AffiliateEarnings.Depreciation,
            ``AffiliateEarnings.Depreciation.excess, ``AffiliateEarnings.Revenue,
            ``AffiliateEarnings.Revenue.added, ``AffiliateEarnings.ExpenseKind, ``AffiliateEarnings.Expense,
            ``AffiliateEarnings.ExpenseKind.allowed, ``AffiliateEarnings.Expense.deducted,
            ``AffiliateEarnings.Year, ``AffiliateEarnings.Year.additions, ``AffiliateEarnings.Year.deductions,
            ``AffiliateEarnings.Year.earnings, ``AffiliateEarnings.toSurplus, ``AffiliateEarnings.explain,
            ``AffiliateEarnings.residence_first, ``AffiliateEarnings.depreciation_capped,
            ``AffiliateEarnings.capital_ignored, ``AffiliateEarnings.rollover_ignored,
            ``AffiliateEarnings.tax_neutral, ``AffiliateEarnings.explain_sound],
          uses := ["R232"] },
        { id := "R575", kind := .law, title := "Straddle years and excluded expenditures for reaccelerated investment incentive property: Regulation 1100(2.011), (2.021)", citation := "ITR 1100(2.011), (2.021)"
          statement := "For a taxation year beginning in 2029 and ending in 2030 (classes other than 44, 46 and 50), beginning " ++
            "in 2026 and ending in 2027 (Classes 44, 46 and 50), or beginning in 2031 and ending in 2032, the A.1 " ++
            "factor of 1100(2) is the average of the two calendar years' factors weighted by the reaccelerated " ++
            "additions that became available for use in each. For property that is reaccelerated investment incentive " ++
            "property only because no one deducted CCA on it before (it was rolled over or previously owned by the " ++
            "taxpayer or a non-arm's length person), amounts incurred before 2025 (unless bought after 2024 from an " ++
            "arm's length dealer's inventory) and amounts deemed deducted after 2024 come out of D.1 and go into F. " ++
            "Proven: outside those years A.1 is the ordinary factor; the parts in D.1 and F add back to the cost; " ++
            "property meeting the second condition is never split; and with no additions the blended factor is nil."
          lean := [``ReacceleratedStraddle.Addition, ``ReacceleratedStraddle.Addition.solelyByFirstCondition,
            ``ReacceleratedStraddle.Addition.excluded, ``ReacceleratedStraddle.Addition.split,
            ``ReacceleratedStraddle.Straddle, ``ReacceleratedStraddle.Straddle.facts,
            ``ReacceleratedStraddle.Straddle.whole, ``ReacceleratedStraddle.Straddle.applies,
            ``ReacceleratedStraddle.blend, ``ReacceleratedStraddle.Straddle.a1Year,
            ``ReacceleratedStraddle.Straddle.adjusted, ``ReacceleratedStraddle.explain,
            ``ReacceleratedStraddle.ordinary, ``ReacceleratedStraddle.split_total,
            ``ReacceleratedStraddle.second_condition, ``ReacceleratedStraddle.blend_empty,
            ``ReacceleratedStraddle.explain_sound],
          uses := ["R476"] },
        { id := "R576", kind := .law, title := "When foreign affiliate elections must be made, and amending an 88(3.3) election: Regulation 5911", citation := "ITR 5911(1) to (6)"
          statement := "The elections on a foreign affiliate's liquidation and distributions (88(3.1), (3.3) and the joint " ++
            "88(3.5) election), the 95(4) relevant cost base election and the 90(3) upstream distribution election " ++
            "are due by the taxpayer's filing-due date for its year that includes the last day of the affiliate's " ++
            "year in which the event or determination occurs; a partnership's are due by the earliest of its members' " ++
            "filing-due dates, and a joint 90(3) election by the earliest of the electors'. An 88(3.3) election made " ++
            "on time may be amended within ten years after that date if the taxpayer made reasonable efforts and the " ++
            "Minister finds it just and equitable. Proven: a partnership's deadline is never later than any member's; " ++
            "only an 88(3.3) election can be amended this way; and a late election never can."
          lean := [``AffiliateElectionDeadlines.Election, ``AffiliateElectionDeadlines.Elector,
            ``AffiliateElectionDeadlines.earliest, ``AffiliateElectionDeadlines.Elector.deadline,
            ``AffiliateElectionDeadlines.deadline, ``AffiliateElectionDeadlines.onTime,
            ``AffiliateElectionDeadlines.amendable, ``AffiliateElectionDeadlines.explain,
            ``AffiliateElectionDeadlines.earliest_le, ``AffiliateElectionDeadlines.partnership_earliest,
            ``AffiliateElectionDeadlines.only_distribution, ``AffiliateElectionDeadlines.late_not_amendable,
            ``AffiliateElectionDeadlines.explain_sound],
          uses := ["R378"] },
        { id := "R577", kind := .law, title := "Clean energy equipment: used property bought within the classes, shutdowns and environmental compliance: Regulations 1102(21), (22), 1104(14) to (17)", citation := "ITR 1102(21), (22); 1104(14) to (17)"
          statement := "Used Class 43.1 or 43.2 property bought within five years from a person who had it in Class 34, 43.1 or " ++
            "43.2 is in the class only up to that person's capital cost; the excess is not. A cogeneration or thermal " ++
            "waste system (and the district energy system it supplies) that fails its operating test solely because " ++
            "of a deficiency, failing or shutdown beyond the taxpayer's control, after having met it, is deemed to " ++
            "meet it while the taxpayer makes all reasonable efforts to rectify it; another person's property counts " ++
            "as part of the system if it would be if owned, uses the system's heat, is necessary to it, and its " ++
            "failure was not foreseeable within five years. Property is in neither class if the taxpayer is in " ++
            "substantial non-compliance with applicable environmental law when it becomes available for use. Proven: " ++
            "non-compliance always excludes; without a shutdown the class is the ordinary one; a shutdown within the " ++
            "taxpayer's control or without reasonable efforts never helps; and a transfer's parts add up to its cost, " ++
            "the part in the class never above the seller's cost."
          lean := [``CleanEnergyCompliance.Cause, ``CleanEnergyCompliance.Shutdown,
            ``CleanEnergyCompliance.Cause.counts, ``CleanEnergyCompliance.Shutdown.deemed,
            ``CleanEnergyCompliance.relieved, ``CleanEnergyCompliance.classWith,
            ``CleanEnergyCompliance.transferSplit, ``CleanEnergyCompliance.explain,
            ``CleanEnergyCompliance.noncompliant_none, ``CleanEnergyCompliance.no_shutdown,
            ``CleanEnergyCompliance.within_control, ``CleanEnergyCompliance.needs_efforts,
            ``CleanEnergyCompliance.split_total, ``CleanEnergyCompliance.in_class_le,
            ``CleanEnergyCompliance.explain_sound],
          uses := ["R565"] },
        { id := "R578", kind := .law, title := "A foreign affiliate's liquidation, stock dividends and grandfathered development incentives in surplus: Regulation 5907(7), (9), (10)", citation := "ITR 5907(7), (9), (10)"
          statement := "When a foreign affiliate is liquidated and dissolved (other than by a foreign merger), its surplus year " ++
            "ends immediately before the distribution that brings the property disposed of in the liquidation to 90% " ++
            "of the value of all its property before the liquidation began; each property it distributes is disposed " ++
            "of for the 88(3) amount (ignoring 88(3.3)), the 95(2)(e) amount, or otherwise its fair market value, and " ++
            "acquired by the recipient at that cost. Stock dividends of a foreign affiliate are nil for the surplus " ++
            "rules, and active business earnings taxed at a reduced rate under a development incentive (not an export " ++
            "incentive) for an investment or agreement before 1976 are exempt earnings. Proven: the recipient's cost " ++
            "is always the deemed proceeds; without an 88(3) or 95(2)(e) amount the proceeds are market value; stock " ++
            "dividends are nil; export incentives never make earnings exempt; and nothing distributed means no early " ++
            "year-end."
          lean := [``LiquidationSurplus.Regime, ``LiquidationSurplus.Distribution,
            ``LiquidationSurplus.Distribution.proceeds, ``LiquidationSurplus.Distribution.cost,
            ``LiquidationSurplus.stubEnd, ``LiquidationSurplus.yearEndsBefore,
            ``LiquidationSurplus.dividendAmount, ``LiquidationSurplus.exempt, ``LiquidationSurplus.explain,
            ``LiquidationSurplus.cost_is_proceeds, ``LiquidationSurplus.other_at_value,
            ``LiquidationSurplus.stock_dividend_nil, ``LiquidationSurplus.export_not_exempt,
            ``LiquidationSurplus.nothing_distributed, ``LiquidationSurplus.explain_sound],
          uses := ["R232"] },
        { id := "R579", kind := .law, title := "Foreign consolidated returns and group loss relief in surplus: Regulation 5907(1.1), (1.2)", citation := "ITR 5907(1.1), (1.2)"
          statement := "Where foreign affiliates file a consolidated or combined return through a primary affiliate, each is " ++
            "treated as paying the tax it would have paid alone: a secondary affiliate's stand-alone tax comes out of " ++
            "the primary's surplus of the kind it would have reduced (and is added to its underlying foreign tax for " ++
            "taxable or hybrid surplus), the group's savings from a secondary's loss go into the primary's surplus of " ++
            "the kind the loss reduced (and come off its underlying tax), and payments between them reverse those " ++
            "amounts, a secondary's payment being its tax and the primary's payment for a loss a refund to the " ++
            "secondary. Group relief under foreign law is treated the same way between the taxpaying and the loss " ++
            "affiliate. Proven: exempt surplus carries no underlying tax; for taxable and hybrid surplus the " ++
            "underlying tax moves opposite to the surplus; and a member that pays its stand-alone tax and is paid for " ++
            "its loss, or a loss paid for in full under group relief, leaves the other affiliate's surplus unchanged."
          lean := [``GroupTaxation.Category, ``GroupTaxation.Adj, ``GroupTaxation.adj, ``GroupTaxation.Member,
            ``GroupTaxation.primaryAdjustments, ``GroupTaxation.reliefAdjustments,
            ``GroupTaxation.memberTaxPaid, ``GroupTaxation.memberRefund, ``GroupTaxation.net,
            ``GroupTaxation.explain, ``GroupTaxation.exempt_no_tax, ``GroupTaxation.mirror,
            ``GroupTaxation.settled_neutral, ``GroupTaxation.relief_paid_neutral,
            ``GroupTaxation.explain_sound],
          uses := ["R232"] },
        { id := "R580", kind := .law, title := "Designated-person dispositions, maximum deductions and foreign rollovers in a foreign affiliate's surplus: Regulation 5907(2.02), (2.03), (5.1)", citation := "ITR 5907(2.02), (2.03), (5.1)"
          statement := "An amount that would be exempt earnings or loss of a foreign affiliate, arising from a disposition of " ++
            "property to a designated person or partnership that is an avoidance transaction, is taxable earnings " ++
            "instead, with its tax. Earnings computed under Part I rules take every deduction at its maximum for " ++
            "years ending after August 19, 2011, and as actually claimed before. When the foreign law recognizes no " ++
            "gain or loss on a disposition of active business capital property to a designated person, the proceeds " ++
            "are its adjusted cost base plus disposition costs, the transferee's cost is the same, and the transferee " ++
            "is deemed to have acquired it when the affiliate did. Proven: moving an amount to taxable earnings never " ++
            "changes the total; without avoidance nothing moves; later years' deductions are at least those claimed; " ++
            "such a rollover produces no gain; and the transferee's cost is the proceeds."
          lean := [``AffiliateEarningsRules.ExemptItem, ``AffiliateEarningsRules.ExemptItem.moved,
            ``AffiliateEarningsRules.ExemptItem.split, ``AffiliateEarningsRules.maxYear,
            ``AffiliateEarningsRules.deduction, ``AffiliateEarningsRules.Rollover,
            ``AffiliateEarningsRules.Rollover.proceeds, ``AffiliateEarningsRules.Rollover.transfereeCost,
            ``AffiliateEarningsRules.Rollover.transfereeAcquired, ``AffiliateEarningsRules.Rollover.gain,
            ``AffiliateEarningsRules.explain, ``AffiliateEarningsRules.split_total,
            ``AffiliateEarningsRules.no_avoidance, ``AffiliateEarningsRules.later_at_least,
            ``AffiliateEarningsRules.rollover_no_gain, ``AffiliateEarningsRules.cost_continuity,
            ``AffiliateEarningsRules.explain_sound],
          uses := ["R574"] },
        { id := "R581", kind := .law, title := "Designating exempt surplus dividends as taxable, individuals' dividends and late surplus elections: Regulations 5900(2), (3), 5901(2.2), (3)", citation := "ITR 5900(2), (3); 5901(2.2), (3)"
          statement := "A Canadian corporation receiving a dividend from a foreign affiliate (other than on a share with a 93(1) " ++
            "election) may designate in its return up to the part otherwise paid out of exempt surplus as paid out of " ++
            "taxable surplus instead, as a separate whole dividend paid immediately after, which moves that amount " ++
            "from the exempt to the taxable part. A dividend an individual receives from its foreign affiliate is " ++
            "paid out of taxable surplus. A late 5901(2.1) election is deemed filed on time if the Minister considers " ++
            "it just and equitable. Proven: a designation never changes the dividend's total; the taxable part never " ++
            "exceeds the original taxable and exempt parts together; a 93(1) share is unchanged; and an individual's " ++
            "dividend is never from exempt surplus."
          lean := [``TaxableDesignation.designate, ``TaxableDesignation.individual,
            ``TaxableDesignation.lateElectionCounts, ``TaxableDesignation.explain,
            ``TaxableDesignation.total_same, ``TaxableDesignation.capped,
            ``TaxableDesignation.elected_unchanged, ``TaxableDesignation.individual_not_exempt,
            ``TaxableDesignation.explain_sound],
          uses := ["R221"] },
        { id := "R582", kind := .law, title := "Salary deferral arrangements: 248(1) definitions, 6(11) to (14) and Regulation 6801", citation := "ITA 248(1) salary deferral arrangement, deferred amount; 6(11)-(14); ITR 6801"
          statement := "A salary deferral arrangement is a plan under which a person has a right to receive salary after the " ++
            "year where one of the main purposes is to postpone tax, unless it is excluded: registered plans, " ++
            "insurance and benefit trusts, training and athlete plans, a bonus paid within 3 years after the end of " ++
            "the year, and the prescribed plans of Regulation 6801 (deferred salary leave plans meeting the leave, 33 " ++
            "1/3% and return conditions, NHL officials, and unhedged deferred share unit plans paid out after " ++
            "departure). The deferred amount (ignoring rights at substantial risk, plus accrued interest outside a " ++
            "trust) is included each year to the extent not already included, except for non-resident services under " ++
            "a plan for employees abroad; 6(14) separates the arrangement from a larger plan. The employer deducts " ++
            "the included amount instead of following 78(4). Proven: a bonus within 3 years and an unhedged share " ++
            "unit plan are never salary deferral arrangements; a plan with no tax-postponing purpose is never one; " ++
            "inclusions catch up with the deferred amount and never exceed it; 6(14) never deems more than was " ++
            "received; and outside an arrangement the employer follows 78(4)."
          lean := [``SalaryDeferral.LeavePlan.prescribed, ``SalaryDeferral.ShareUnitPlan.prescribed,
            ``SalaryDeferral.Plan.excluded, ``SalaryDeferral.Arrangement.isSda,
            ``SalaryDeferral.deferredAmount, ``SalaryDeferral.inclusion, ``SalaryDeferral.fromArrangement,
            ``SalaryDeferral.employerDeduction, ``SalaryDeferral.explain,
            ``SalaryDeferral.bonus_within_3_years, ``SalaryDeferral.share_units_out,
            ``SalaryDeferral.no_purpose, ``SalaryDeferral.catches_up, ``SalaryDeferral.inclusion_le,
            ``SalaryDeferral.from_le, ``SalaryDeferral.employer_78_4, ``SalaryDeferral.explain_sound],
          uses := ["R214"] },
        { id := "R583", kind := .law, title := "Extended meaning of carrying on business in Canada, and the offshore: sections 253 and 255", citation := "ITA 253, 255"
          statement := "A non-resident (or a trust subject to Part XII.2) is deemed to carry on business in Canada in respect of " ++
            "producing, manufacturing, constructing or otherwise making anything in Canada (even if exported unsold), " ++
            "soliciting orders or offering anything for sale in Canada through an agent or servant, or disposing of " ++
            "Canadian resource property (unless 66.2(1)(a) or 66.4(1)(a) includes the proceeds), timber resource " ++
            "property that is not depreciable property, or Canadian real property that is not capital property. " ++
            "Canada includes the seabed and subsoil of submarine areas for which Canadian mineral or hydrocarbon " ++
            "rights are granted, and the seas and airspace above them for resource activities. A non-resident " ++
            "corporation that carries on business in Canada, in fact or by section 253, must file a return. Proven: " ++
            "manufacturing in Canada is always deemed business; soliciting without an agent or servant and selling " ++
            "real property held as capital property never are; licensed seabed is in Canada and the airspace above it " ++
            "only for resource activities; residents are untouched; and every deemed business files."
          lean := [``DeemedBusiness.Place.inCanada, ``DeemedBusiness.Activity.deemed,
            ``DeemedBusiness.Person.deemedActivities, ``DeemedBusiness.Person.carriesOnBusiness,
            ``DeemedBusiness.mustFile, ``DeemedBusiness.explain, ``DeemedBusiness.produces_on_land,
            ``DeemedBusiness.no_agent, ``DeemedBusiness.capital_realty, ``DeemedBusiness.offshore,
            ``DeemedBusiness.resident_untouched, ``DeemedBusiness.deemed_files,
            ``DeemedBusiness.explain_sound],
          uses := ["R410"] },
        { id := "R584", kind := .law, title := "The general limitation to reasonable outlays: section 67", citation := "ITA 67"
          statement := "In computing income, no deduction is made for an outlay or expense otherwise deductible except to the " ++
            "extent it was reasonable in the circumstances. The reasonable amount is either settled or a judgment " ++
            "call (family salaries, related-party management fees, rent to a shareholder), and a finding on a " ++
            "disputed amount relies on that judgment. Section 67 then feeds 67.1 for meals and entertainment. Proven: " ++
            "the deducted and denied parts add up to the outlay; never more is deducted than was laid out; an outlay " ++
            "nothing makes deductible stays non-deductible; an outlay reasonable in full is deducted in full; and a " ++
            "disputed amount's finding names its judgment."
          lean := [``ReasonableOutlays.Outlay.reasonablePart, ``ReasonableOutlays.Outlay.deductible,
            ``ReasonableOutlays.Outlay.denied, ``ReasonableOutlays.throughMeals, ``ReasonableOutlays.explain,
            ``ReasonableOutlays.split, ``ReasonableOutlays.deductible_le, ``ReasonableOutlays.not_otherwise,
            ``ReasonableOutlays.whole_deducted, ``ReasonableOutlays.relies,
            ``ReasonableOutlays.explain_sound],
          uses := ["R74"] },
        { id := "R585", kind := .law, title := "Corporate returns under Parts I.3, IV.1 and VI, signing, and officers' liability for offences: sections 181.6 to 181.71, 187.5 to 187.61, 190.2 to 190.211, 191.6, 236 and 242", citation := "ITA 181.6, 181.7, 181.71, 187.5, 187.6, 187.61, 190.2, 190.21, 190.211, 191.6, 236, 242"
          statement := "A corporation liable to Part IV.1 tax files a Part IV.1 return by its Part I filing-due date; one liable " ++
            "to Part VI or Part I.3 tax, or that would be but for the Part I surtax credit, files a return of capital " ++
            "by the same day. Assessment, interest, penalties and appeals apply to Parts I.3, IV.1, VI and VI.1, and " ++
            "section 27 to Parts I.3, IV.1 and VI. A corporation's documents are signed by its president, secretary " ++
            "or treasurer, or another person the board authorizes. An officer, director or agent who directed, " ++
            "authorized, assented to, acquiesced in or participated in the corporation's offence is a party to it, " ++
            "whether or not the corporation is prosecuted. Proven: a corporation sheltered by the surtax credit still " ++
            "files; Part IV.1 returns are filed only when tax is payable; a liable corporation always files; the " ++
            "three named officers may always sign; and an officer's liability does not depend on the corporation's " ++
            "prosecution."
          lean := [``CorporateReturns.Liability.mustFile, ``CorporateReturns.dueDate,
            ``CorporateReturns.divisionsIAndJApply, ``CorporateReturns.section27Applies,
            ``CorporateReturns.Signer.valid, ``CorporateReturns.Role.party, ``CorporateReturns.explain,
            ``CorporateReturns.sheltered_files, ``CorporateReturns.iv1_only_liable,
            ``CorporateReturns.liable_files, ``CorporateReturns.officers_sign, ``CorporateReturns.independent,
            ``CorporateReturns.explain_sound],
          uses := ["R410"] },
        { id := "R586", kind := .law, title := "Insurers buying their shares on mutualization: section 139", citation := "ITA 139"
          statement := "When a Canadian insurance corporation applies an amount to buy its own shares under a mutualization " ++
            "proposal under the Insurance Companies Act or a provincial conversion law, section 15 includes nothing " ++
            "in a shareholder's income, and no part of the amount is a 138(7) payment to shareholders or a section 84 " ++
            "dividend, so the whole amount is the shareholder's proceeds of disposition. Proven: on a mutualization " ++
            "there is no deemed dividend and no benefit, and the whole amount received is proceeds; otherwise the " ++
            "proceeds are exactly those of an ordinary 84(3) redemption."
          lean := [``Mutualization.Purchase.applies, ``Mutualization.Purchase.dividend,
            ``Mutualization.Purchase.benefit, ``Mutualization.Purchase.paidToShareholders,
            ``Mutualization.Purchase.proceeds, ``Mutualization.Purchase.disposition, ``Mutualization.explain,
            ``Mutualization.no_dividend, ``Mutualization.all_proceeds, ``Mutualization.otherwise_redemption,
            ``Mutualization.no_benefit, ``Mutualization.explain_sound],
          uses := ["R25", "R8"] },
        { id := "R587", kind := .law, title := "Foreign accrual tax paid through foreign consolidation or loss transfers: Regulations 5907(1.3) to (1.7)", citation := "ITR 5907(1.3)-(1.7)"
          statement := "Where a foreign affiliate files on a consolidated or combined basis with other corporations in its " ++
            "country, or deducts another corporation's loss, the amount it pays them for the tax it would otherwise " ++
            "have paid on FAPI included under 91(1) is foreign accrual tax applicable to that FAPI. The amount is " ++
            "reduced to the extent it relates to loss portions that would not be a foreign accrual property loss or " ++
            "capital loss of a Canadian group's controlled affiliate, and to capital loss portions the affiliate " ++
            "could not have deducted against its FAPI. The first reduction becomes foreign accrual tax in the year " ++
            "the group's losses are fully absorbed, if that is within five years and the taxpayer shows no other " ++
            "losses were used. Proven: foreign accrual tax never exceeds the amount paid or the tax otherwise " ++
            "payable; the loss reduction never exceeds its loss part; what is allowed and what is reduced add up to " ++
            "the prescribed amount; recovery happens only within the five years; and nothing is recovered without the " ++
            "taxpayer's showing."
          lean := [``ConsolidatedFat.Payment.prescribed, ``ConsolidatedFat.Payment.after14,
            ``ConsolidatedFat.Payment.reduction14, ``ConsolidatedFat.Payment.fatNow,
            ``ConsolidatedFat.Payment.designatedYear, ``ConsolidatedFat.Payment.fatLater,
            ``ConsolidatedFat.deductionNow, ``ConsolidatedFat.explain, ``ConsolidatedFat.now_le,
            ``ConsolidatedFat.reduction_le, ``ConsolidatedFat.split, ``ConsolidatedFat.within_five,
            ``ConsolidatedFat.needs_showing, ``ConsolidatedFat.explain_sound],
          uses := ["R173"] },
        { id := "R588", kind := .law, title := "Recharacterized payments between affiliates, 95(2)(d.1) dispositions and currency conversion: Regulations 5907(2.7), (5.01), (9.1)", citation := "ITR 5907(2.7), (5.01), (9.1)"
          statement := "Where a foreign affiliate's receipt of an amount paid or payable by another affiliate is active business " ++
            "income under 95(2)(a)(i) or (ii), the payer deducts the amount in computing its active business earnings " ++
            "for its earliest year in which it was paid or payable, and in no other year (unless already deducted " ++
            "under 5907(2)(j)); under 95(2)(a)(ii)(D) the second affiliate deducts it against an active business it " ++
            "is deemed to carry on in its country that year. Canadian-currency gains and losses are converted into " ++
            "the calculating currency at the rate on the disposition date, and 95(2)(d.1) governs the earnings and " ++
            "cost on dispositions it applies to. Proven: the amount is deducted in no year but the earliest, never " ++
            "before it is paid or payable, never twice, and exactly once over a span of years; and conversion at par " ++
            "changes nothing."
          lean := [``RecharacterizedPayments.Payment.earliest, ``RecharacterizedPayments.Payment.deductionIn,
            ``RecharacterizedPayments.Payment.deemedActive, ``RecharacterizedPayments.Payment.totalOver,
            ``RecharacterizedPayments.inclusion, ``RecharacterizedPayments.convert,
            ``RecharacterizedPayments.underD1, ``RecharacterizedPayments.explain,
            ``RecharacterizedPayments.only_earliest, ``RecharacterizedPayments.not_early,
            ``RecharacterizedPayments.no_double, ``RecharacterizedPayments.once,
            ``RecharacterizedPayments.par, ``RecharacterizedPayments.explain_sound],
          uses := ["R183"] },
        { id := "R589", kind := .law, title := "Electing book depreciation in a treaty affiliate's earnings: Regulations 5907(2.1) to (2.4), (2.6)", citation := "ITR 5907(2.1)-(2.4), (2.6)"
          statement := "Where a Canadian corporation and its non-arm's length Canadian group elect for an active business of an " ++
            "affiliate resident in a designated treaty country, the affiliate's earnings add the excess of each " ++
            "property's deduction in the earnings computation over its depreciation in the affiliate's financial " ++
            "statements, deduct the reverse excess, and on a disposition (or merger) reverse the earlier years' " ++
            "adjustments. A late election catches up the adjustments the earlier years would have produced. A later " ++
            "non-arm's length holder, including an amalgamated successor or a section 85 transferee, is deemed to " ++
            "have elected, and the election is due with the earliest Part I return for the following year. Proven: " ++
            "agreeing deductions change nothing; a disposal leaves only that year's own adjustment over the " ++
            "property's life; a late election catches up the earlier years exactly, and cancels against a same-year " ++
            "disposal; with no properties the election is neutral; and an arm's length buyer is not deemed to elect."
          lean := [``BookDepreciation.Deductions.net, ``BookDepreciation.Property.earlierNet,
            ``BookDepreciation.Property.adjustment, ``BookDepreciation.earnings,
            ``BookDepreciation.Successor.deemedElected, ``BookDepreciation.deadline,
            ``BookDepreciation.explain, ``BookDepreciation.agree, ``BookDepreciation.reverses,
            ``BookDepreciation.catches_up, ``BookDepreciation.late_disposed, ``BookDepreciation.none_neutral,
            ``BookDepreciation.arms_length, ``BookDepreciation.explain_sound],
          uses := ["R574"] },
        { id := "R590", kind := .law, title := "Foreign mergers and FAPI stub periods in the surplus computations: Regulations 5907(8), (8.1)", citation := "ITR 5907(8), (8.1)"
          statement := "For the surplus computations, an affiliate formed on a foreign merger starts its first year at the " ++
            "merger, and a predecessor's year ends just before it. Where 91(1.2) applies at a particular time, the " ++
            "attributed amounts (FAPI-relevant income, gains and losses for the stub period, other gains and losses " ++
            "on non-excluded property disposed of in it or at the particular time, and foreign tax on them) are " ++
            "computed as if the affiliate's year ended at the stub-period end time, with events at the particular " ++
            "time moved there. The stub period runs from just after the later of the last 91(1.2) time and the last " ++
            "year end. Proven: without 91(1.2) nothing moves; active business amounts and gains on excluded property " ++
            "are never attributed; every placed attributed amount falls in the year ending at the stub-period end " ++
            "time; the stub period never starts before the last year end; and 91(1.2) needs an inclusion."
          lean := [``SurplusStubPeriods.mergerYears, ``SurplusStubPeriods.stubPeriod,
            ``SurplusStubPeriods.Amount.attributed, ``SurplusStubPeriods.Amount.placed,
            ``SurplusStubPeriods.applies, ``SurplusStubPeriods.attributedTotal, ``SurplusStubPeriods.explain,
            ``SurplusStubPeriods.no_move, ``SurplusStubPeriods.other_not, ``SurplusStubPeriods.excluded_not,
            ``SurplusStubPeriods.in_stub_year, ``SurplusStubPeriods.after_year_end,
            ``SurplusStubPeriods.needs_inclusion, ``SurplusStubPeriods.explain_sound],
          uses := ["R328"] },
        { id := "R591", kind := .law, title := "Foreign tax credit generators in underlying foreign tax: Regulations 5907(1.03) to (1.09)", citation := "ITR 5907(1.03)-(1.09)"
          statement := "Income or profits tax on a foreign affiliate's foreign accrual property income does not count toward its " ++
            "underlying foreign tax for a year if, at any time in the year, a specified owner (the corporation, its " ++
            "affiliates, their partnerships, or a related Canadian person whose affiliate funded the affiliate as " ++
            "part of the series other than by arm's length debt or shares) is considered under the foreign law to own " ++
            "less than all the shares, or a lesser share of the income, of a pertinent person or partnership (the " ++
            "affiliate, equity-linked affiliates, their partnerships, and the funding chain). Differences solely in " ++
            "entity classification or in computing or allocating partnership income do not count; shares whose " ++
            "dividends are deductible abroad always do. Proven: tax on active earnings always counts; " ++
            "classification-only differences are not generators; deductible dividends are; unrelated holders and " ++
            "arm's length funding are outside the rule; and the result matches the 91(4.1) rule for foreign accrual " ++
            "tax on the same chain."
          lean := [``SurplusGenerators.Owner.specified, ``SurplusGenerators.Entity.pertinent,
            ``SurplusGenerators.Link.generator, ``SurplusGenerators.counted, ``SurplusGenerators.explain,
            ``SurplusGenerators.active_counts, ``SurplusGenerators.classification_only,
            ``SurplusGenerators.deductible_dividends, ``SurplusGenerators.other_owner,
            ``SurplusGenerators.arms_length_funding, ``SurplusGenerators.parallels_fat,
            ``SurplusGenerators.explain_sound],
          uses := ["R328"] },
        { id := "R592", kind := .law, title := "Tax paid by a shareholder affiliate on a transparent affiliate's income: Regulations 5907(1.091), (1.092)", citation := "ITR 5907(1.091), (1.092)"
          statement := "Where a foreign affiliate with an equity percentage in another affiliate is liable under the foreign law " ++
            "for tax on both its own and the other's income (other than solely as a consolidated group member), the " ++
            "shareholder affiliate is treated as paying only its stand-alone tax; the transparent affiliate's " ++
            "stand-alone tax comes out of the shareholder affiliate's exempt, hybrid or taxable surplus, with the " ++
            "matching underlying tax added; savings from the transparent affiliate's losses go back into the surplus " ++
            "the loss reduced; payments between them for that tax or those losses are the transparent affiliate's tax " ++
            "paid or refund and reverse the shareholder affiliate's adjustments; and payments between transparent " ++
            "affiliates pass through the shareholder affiliate. Proven: consolidated filing alone is outside the " ++
            "rule; the shareholder affiliate bears only its stand-alone tax; a transparent affiliate that settles its " ++
            "own tax and losses leaves the surplus unchanged; and without the rule nothing is adjusted."
          lean := [``TransparentAffiliates.Conditions.applies, ``TransparentAffiliates.shareholderTax,
            ``TransparentAffiliates.adjustments, ``TransparentAffiliates.transparentTax,
            ``TransparentAffiliates.transparentRefund, ``TransparentAffiliates.routed,
            ``TransparentAffiliates.explain, ``TransparentAffiliates.consolidated_excluded,
            ``TransparentAffiliates.standalone_only, ``TransparentAffiliates.settled_neutral,
            ``TransparentAffiliates.off_nothing, ``TransparentAffiliates.explain_sound],
          uses := ["R579"] },
        { id := "R593", kind := .law, title := "The FAPI of a foreign affiliate that becomes resident in Canada: Regulations 5907(13) to (15)", citation := "ITR 5907(13)-(15); ITA 128.1(1)(d)"
          statement := "When a foreign affiliate of a Canadian taxpayer becomes resident in Canada, 128.1(1)(d) includes a " ++
            "prescribed amount in its FAPI for its last foreign year: X + Y. X is the affiliate's taxable surplus " ++
            "(less FAPI net earnings, adjusted for the foreign tax its deemed dispositions would have attracted or " ++
            "refunded beyond treaty relief) in excess of the grossed-up underlying foreign tax not related to FAPI, " ++
            "times the relevant tax factor less one, plus the net 92(1) additions already taxed. Y is the hybrid " ++
            "surplus, adjusted the same way, in excess of the hybrid underlying tax times the factor less one half, " ++
            "plus half the hybrid surplus. Proven: treaty relief never counts more than the notional tax; with no " ++
            "surplus nothing is prescribed; and a deficit alone never produces a prescribed amount."
          lean := [``ImmigratingAffiliate.Notional.excess, ``ImmigratingAffiliate.total,
            ``ImmigratingAffiliate.Accounts.xa, ``ImmigratingAffiliate.Accounts.g,
            ``ImmigratingAffiliate.Accounts.xb, ``ImmigratingAffiliate.Accounts.x,
            ``ImmigratingAffiliate.Accounts.ya, ``ImmigratingAffiliate.Accounts.u,
            ``ImmigratingAffiliate.Accounts.yb, ``ImmigratingAffiliate.Accounts.y,
            ``ImmigratingAffiliate.prescribed, ``ImmigratingAffiliate.withPrescribed,
            ``ImmigratingAffiliate.explain, ``ImmigratingAffiliate.excess_le,
            ``ImmigratingAffiliate.empty_nil, ``ImmigratingAffiliate.deficit_nil,
            ``ImmigratingAffiliate.explain_sound],
          uses := ["R173", "R318"] },
        { id := "R594", kind := .law, title := "Consolidated groups with related Canadian owners and transparent affiliates: Regulations 5907(1.11) to (1.13), (1.21), (1.22)", citation := "ITR 5907(1.11)-(1.13), (1.21), (1.22)"
          statement := "For the consolidated group rule, a foreign affiliate of a related Canadian corporation (other than one " ++
            "related only through a 251(5)(b) right) counts as the corporation's affiliate. Where a secondary " ++
            "affiliate of a consolidated group is taxed on a transparent affiliate's income, that income is in the " ++
            "secondary affiliate's surplus of the same kind and the added stand-alone tax reduces the primary " ++
            "affiliate's surplus of that kind; the transparent affiliate's losses used by the group, or claimed by a " ++
            "shareholder affiliate under group relief, are the member's own losses, reducing the same kind of " ++
            "surplus. Proven: a 251(5)(b) right alone does not bring an affiliate in; the transparent affiliate's tax " ++
            "reduces the primary affiliate's surplus in the category its income increased; the income enters the " ++
            "member's surplus exactly; and losses keep their category."
          lean := [``GroupTransparency.deemedAffiliate, ``GroupTransparency.applies13,
            ``GroupTransparency.memberSurplus, ``GroupTransparency.asMember, ``GroupTransparency.lossSurplus,
            ``GroupTransparency.asReliefLoss, ``GroupTransparency.explain, ``GroupTransparency.right_only,
            ``GroupTransparency.tax_follows_income, ``GroupTransparency.income_in_surplus,
            ``GroupTransparency.loss_same_category, ``GroupTransparency.explain_sound],
          uses := ["R579"] },
        { id := "R595", kind := .law, title := "General rules for the surplus computations: Regulations 5907(1.01), (1.02), (3) to (6), (11.11)", citation := "ITR 5907(1.01), (1.02), (3)-(6), (11.11)"
          statement := "The surplus definitions apply for section 113. An affiliate acquired in a year other than through a " ++
            "non-arm's length transaction, and resident in a designated treaty country at year end, is treated as " ++
            "resident there all year. An affiliate held on January 1, 1972 is treated as acquired that day. A state, " ++
            "province or other subdivision's government is the country's government. Capital gains and losses follow " ++
            "95(2), and the surplus amounts are kept consistently in the residence country's currency or another the " ++
            "corporation shows is reasonable. An information exchange agreement takes effect from the first day of " ++
            "the affiliate's year in which it enters into force. Proven: a non-arm's length acquisition does not " ++
            "backdate residence; no affiliate is treated as acquired before 1972; every level of government counts; " ++
            "without a reasonable showing the residence currency is used; and an agreement entering into force " ++
            "mid-year takes effect from the year's start."
          lean := [``SurplusGeneralRules.residentThroughout, ``SurplusGeneralRules.becameAffiliate,
            ``SurplusGeneralRules.Government.isCountry, ``SurplusGeneralRules.calculatingCurrency,
            ``SurplusGeneralRules.tieaEffective, ``SurplusGeneralRules.withTiea,
            ``SurplusGeneralRules.explain, ``SurplusGeneralRules.non_arms_length,
            ``SurplusGeneralRules.not_before_1972, ``SurplusGeneralRules.all_levels,
            ``SurplusGeneralRules.default_currency, ``SurplusGeneralRules.from_year_start,
            ``SurplusGeneralRules.explain_sound],
          uses := ["R484"] },
        { id := "R596", kind := .law, title := "Designated-person exceptions for transfers on the way out of the group: Regulations 5907(2.01) and (2.011)", citation := "ITR 5907(2.01), (2.011)"
          statement := "The surplus rules that ignore a foreign rollover gain or loss on a transfer to a designated person " ++
            "(5907(2)(f)(ii), (j)(iii)) and deem the proceeds to be cost (5907(5.1)) do not apply to a transfer to " ++
            "another foreign affiliate if the only consideration is its shares (and assumed ordinary-course debts) " ++
            "and all those shares are sold to a non-designated person within 90 days, or if it is a 15(1.5)(c)(i) " ++
            "foreign merger and a non-designated person owns all the transferee's shares within 180 days; in either " ++
            "case the property must not be sold in the series. Proven: a transferee that stays in the group is never " ++
            "excepted; a sale of the property in the series, boot, or a designated buyer blocks the exception; an " ++
            "excepted gain is added to earnings and its proceeds are the ordinary ones; and without the exception " ++
            "nothing changes."
          lean := [``DesignatedPersonExceptions.Consideration, ``DesignatedPersonExceptions.Route,
            ``DesignatedPersonExceptions.Transfer, ``DesignatedPersonExceptions.Transfer.under201,
            ``DesignatedPersonExceptions.Transfer.under2011, ``DesignatedPersonExceptions.Transfer.excepted,
            ``DesignatedPersonExceptions.Transfer.revenue, ``DesignatedPersonExceptions.Transfer.expense,
            ``DesignatedPersonExceptions.Transfer.rollover, ``DesignatedPersonExceptions.explain,
            ``DesignatedPersonExceptions.stays_not_excepted, ``DesignatedPersonExceptions.series_blocks,
            ``DesignatedPersonExceptions.designated_buyer, ``DesignatedPersonExceptions.boot_blocks,
            ``DesignatedPersonExceptions.excepted_revenue_added,
            ``DesignatedPersonExceptions.excepted_proceeds,
            ``DesignatedPersonExceptions.not_excepted_unchanged, ``DesignatedPersonExceptions.explain_sound],
          uses := ["R574", "R580"] },
        { id := "R597", kind := .law, title := "A foreign affiliate's earnings when its business is deemed to start in Canada: Regulation 5907(2.9)", citation := "ITR 5907(2.9)"
          statement := "When 95(2)(k.1) gives a foreign affiliate's business a fresh start in Canada, the affiliate's earnings " ++
            "for the preceding year from that business are increased by the reserves it actually claimed above those " ++
            "deemed claimed and, for each property deemed disposed of, its value above its relevant cost base less " ++
            "the capital gain; its loss is increased by the deemed reserves above the actual ones and each property's " ++
            "cost above its value; a partnership operator uses the 5908(13) amounts; and the deemed disposition and " ++
            "reacquisition at fair market value also apply for 5907. Proven: the reserve parts net to actual less " ++
            "deemed reserves; a property with a gain adds its value above cost less the capital gain; a property with " ++
            "a loss adds its shortfall to the loss only; without (k.1) the earnings are unchanged; and a business " ++
            "that stays active never gets a fresh start."
          lean := [``FreshStartEarnings.pos, ``FreshStartEarnings.Property,
            ``FreshStartEarnings.Property.toEarnings, ``FreshStartEarnings.Property.toLoss,
            ``FreshStartEarnings.Property.reacquiredCost, ``FreshStartEarnings.Operator,
            ``FreshStartEarnings.Operator.earningsAddition, ``FreshStartEarnings.Operator.lossAddition,
            ``FreshStartEarnings.FreshStart, ``FreshStartEarnings.FreshStart.applies,
            ``FreshStartEarnings.FreshStart.adjustment, ``FreshStartEarnings.FreshStart.precedingEarnings,
            ``FreshStartEarnings.explain, ``FreshStartEarnings.pos_sub, ``FreshStartEarnings.reserves_net,
            ``FreshStartEarnings.property_gain, ``FreshStartEarnings.property_loss,
            ``FreshStartEarnings.no_fresh_start, ``FreshStartEarnings.active_never,
            ``FreshStartEarnings.explain_sound],
          uses := ["R488", "R574"] },
        { id := "R598", kind := .law, title := "Pension corporations: 149(1)(o.1) to (o.3) and Regulation 4802(1)", citation := "ITA 149(1)(o.1)-(o.3); ITR 4802(1)"
          statement := "No Part I tax is payable by a corporation that only administers a registered pension plan and is " ++
            "accepted as its funding medium; by a pension investment corporation that either was incorporated before " ++
            "November 17, 1978 to administer a plan or has limited itself to real property, Canadian resource " ++
            "properties or pension-permitted investments (98% of assets and income), with its borrowing limited " ++
            "accordingly, so long as all its shares are owned by registered pension plans, their trusts or segregated " ++
            "funds, or persons prescribed by Regulation 4802(1) (or, without share capital, its property is held only " ++
            "for plans); or by a prescribed small business investment corporation. Proven: one share held by an " ++
            "outsider ends the exemption; a corporation with no holders does not qualify; an investment corporation " ++
            "below 98% does not qualify; every pension entity is a qualifying holder; and an (o.1) corporation needs " ++
            "the Minister's acceptance."
          lean := [``PensionCorporations.Holder, ``PensionCorporations.Holder.pensionEntity,
            ``PensionCorporations.Holder.prescribed, ``PensionCorporations.Holder.qualifies,
            ``PensionCorporations.Kind, ``PensionCorporations.Kind.qualifies, ``PensionCorporations.Ownership,
            ``PensionCorporations.Ownership.qualifies, ``PensionCorporations.Corporation,
            ``PensionCorporations.Corporation.o1, ``PensionCorporations.Corporation.o2,
            ``PensionCorporations.Corporation.o3, ``PensionCorporations.Corporation.exempt,
            ``PensionCorporations.exemptUnder149, ``PensionCorporations.explain,
            ``PensionCorporations.outsider_blocks, ``PensionCorporations.no_holders,
            ``PensionCorporations.below_98, ``PensionCorporations.pension_qualifies,
            ``PensionCorporations.needs_acceptance, ``PensionCorporations.explain_sound],
          uses := ["R407"] },
        { id := "R599", kind := .law, title := "Income from logging operations in a province and the recognized logging taxes: Regulation 700", citation := "ITR 700"
          statement := "A taxpayer's income from logging operations in a province, for the 127(1) logging tax credit, is its " ++
            "income from selling logs cut or acquired there before or on delivery to a mill, from selling standing " ++
            "timber or cutting rights there, and the province's value of exported logs less their costs; if it " ++
            "processes the logs in Canada, it adds its income from all sources less its unrelated income, those " ++
            "amounts and a processing allowance of 8% of its Schedule II processing property (kept between 35% and " ++
            "65% of the remaining income), shared among provinces by the quantity of timber cut or acquired in each. " ++
            "The British Columbia and Quebec logging taxes are of general application. Proven: the allowance never " ++
            "exceeds 65% of positive remaining income; without processing only the direct amounts count; a single " ++
            "province takes all the processing income; and Ontario has no recognized logging tax."
          lean := [``LoggingIncome.Province, ``LoggingIncome.Province.exports,
            ``LoggingIncome.Province.direct, ``LoggingIncome.Taxpayer, ``LoggingIncome.Taxpayer.remaining,
            ``LoggingIncome.allowance, ``LoggingIncome.Taxpayer.processing,
            ``LoggingIncome.Taxpayer.totalQuantity, ``LoggingIncome.Taxpayer.loggingIncome,
            ``LoggingIncome.recognizedTax, ``LoggingIncome.Taxpayer.toCredit, ``LoggingIncome.Taxpayer.credit,
            ``LoggingIncome.explain, ``LoggingIncome.allowance_le, ``LoggingIncome.no_processing,
            ``LoggingIncome.single_province, ``LoggingIncome.ontario_no_tax, ``LoggingIncome.explain_sound],
          uses := ["R311"] },
        { id := "R600", kind := .law, title := "The prescribed proportion of taxable capital employed in Canada: Regulation 8601", citation := "ITR 8601"
          statement := "A corporation's taxable capital employed in Canada (181.2(1)) is its taxable capital times the taxable " ++
            "income earned in the provinces under Part IV of the Regulations (or that would be, if all its Canadian " ++
            "permanent establishments were in a province) over its taxable income, with nil taxable income deemed to " ++
            "be $1,000 and an airline corporation's numerator computed under its own reading. Proven: the denominator " ++
            "is never nil; nil taxable income is treated as $1,000; a corporation with a single Canadian " ++
            "establishment employs all its taxable capital in Canada; the proportion never exceeds the taxable " ++
            "capital when the numerator is at most the denominator; and a corporation with no Canadian establishment " ++
            "employs none."
          lean := [``PrescribedProportion.deemedIncome, ``PrescribedProportion.Facts,
            ``PrescribedProportion.Facts.c, ``PrescribedProportion.Facts.canadianPlaces,
            ``PrescribedProportion.Facts.b, ``PrescribedProportion.Facts.proportion,
            ``PrescribedProportion.Facts.basisPoints, ``PrescribedProportion.withProportion,
            ``PrescribedProportion.explain, ``PrescribedProportion.c_pos, ``PrescribedProportion.nil_income,
            ``PrescribedProportion.single_establishment, ``PrescribedProportion.proportion_le,
            ``PrescribedProportion.no_canadian, ``PrescribedProportion.explain_sound],
          uses := ["R197", "R278"] },
        { id := "R601", kind := .law, title := "Federal Crown corporations: section 27, 124(3) and Regulation 7100", citation := "ITA 27, 124(3); ITR 7100"
          statement := "Part I applies to a federal Crown corporation as if the income, property and debts of the businesses and " ++
            "Crown property it carries on or administers as agent of Her Majesty were its own. The federal Crown " ++
            "corporations prescribed by Regulation 7100 (CDIC, Canada Hibernia, Canada Lands, CMHC, Canada Post, the " ++
            "CBC, Cape Breton Development, Freshwater Fish, the Mint, VIA Rail, Project Deliver II and Build Canada " ++
            "Homes) and the corporations they control are not private corporations and cannot use 149(1)(d) to (d.4); " ++
            "Crown land transferred to one for disposition is not business property; and no 124(1) abatement is " ++
            "allowed on income an Act of Parliament exempts or to a prescribed agent of Her Majesty. Proven: a " ++
            "prescribed corporation and its subsidiary are never private; a prescribed corporation wholly owned by " ++
            "the Crown is not exempt under 149(1)(d); a prescribed agent gets no abatement; agency income is the " ++
            "corporation's own; and an unlisted Crown corporation is not prescribed."
          lean := [``CrownCorporations.Crown, ``CrownCorporations.Crown.prescribed,
            ``CrownCorporations.Corporation, ``CrownCorporations.Corporation.prescribed,
            ``CrownCorporations.Corporation.caught, ``CrownCorporations.Corporation.income,
            ``CrownCorporations.Corporation.isPrivate, ``CrownCorporations.Corporation.exemptUnder,
            ``CrownCorporations.Corporation.landOnAccountOfCapital, ``CrownCorporations.Corporation.abatement,
            ``CrownCorporations.explain, ``CrownCorporations.prescribed_not_private,
            ``CrownCorporations.subsidiary_not_private, ``CrownCorporations.no_d,
            ``CrownCorporations.agent_no_abatement, ``CrownCorporations.agency_income,
            ``CrownCorporations.other_not_prescribed, ``CrownCorporations.explain_sound],
          uses := ["R523", "R407", "R278"] },
        { id := "R602", kind := .law, title := "Accessibility renovations and devices, and refunded duties: 20(1)(qq), (rr), 12(1)(z.6) and Regulations 8800, 8801", citation := "ITA 20(1)(qq), (rr), 12(1)(z.6); ITR 8800, 8801"
          statement := "A taxpayer deducts in full, despite the capital and personal expense prohibitions, amounts paid for " ++
            "prescribed renovations to a building it uses primarily to earn income (ramps, hand-activated door " ++
            "openers, and bathroom, elevator or doorway modifications for wheelchairs) made so mobility-impaired " ++
            "individuals can enter and move within it, and for prescribed disability-specific devices (elevator " ++
            "position indicators, visual fire alarms, listening and telephone devices, and disability-specific " ++
            "software and hardware attachments). A refund of a countervailing or anti-dumping duty deducted under " ++
            "20(1)(vv) is income. Proven: every outlay is either deducted or capitalized; a ramp at a building not " ++
            "used to earn income is not deductible; and a refund of duty on depreciable property is not included."
          lean := [``AccessibilityOutlays.Renovation, ``AccessibilityOutlays.Device,
            ``AccessibilityOutlays.Renovation.prescribed, ``AccessibilityOutlays.Device.prescribed,
            ``AccessibilityOutlays.Outlay, ``AccessibilityOutlays.Outlay.deductible,
            ``AccessibilityOutlays.deduction, ``AccessibilityOutlays.capitalized,
            ``AccessibilityOutlays.dutyRefund, ``AccessibilityOutlays.explain, ``AccessibilityOutlays.split,
            ``AccessibilityOutlays.personal_ramp, ``AccessibilityOutlays.depreciable_refund,
            ``AccessibilityOutlays.explain_sound],
          uses := ["R495"] },
        { id := "R603", kind := .law, title := "Amounts prescribed out of 12(1)(x): Regulation 7300", citation := "ITR 7300"
          statement := "These amounts are prescribed, so 12(1)(x) does not include them: Native Economic Development Board and " ++
            "Aboriginal Capital Corporation Program funding to a corporation wholly owned by or for aboriginal " ++
            "individuals whose purpose is financing aboriginal enterprises; Regulation 6702 venture capital " ++
            "assistance; forgiven federal (and matching provincial) student loans; emissions allowances issued under " ++
            "federal or provincial law; and the battery production contributions under the two 2023 special " ++
            "contribution agreements. Proven: a prescribed amount is never included; funding to a corporation with " ++
            "other owners is not prescribed; and other amounts are left unchanged."
          lean := [``PrescribedInducements.Owners, ``PrescribedInducements.Kind,
            ``PrescribedInducements.Kind.prescribed, ``PrescribedInducements.withPrescribed,
            ``PrescribedInducements.explain, ``PrescribedInducements.prescribed_excluded,
            ``PrescribedInducements.other_owners, ``PrescribedInducements.other_unchanged,
            ``PrescribedInducements.explain_sound],
          uses := ["R151"] },
        { id := "R604", kind := .law, title := "Immediate expensing for associated groups: Regulations 1104(3.4) to (3.6)", citation := "ITR 1104(3.4)-(3.6)"
          statement := "If associated eligible persons do not file the agreement sharing the $1,500,000 immediate expensing " ++
            "limit within 30 days of the Minister's notice, the Minister allocates it. A person with several taxation " ++
            "years ending in one calendar year, associated in two or more with the same person, is limited in each " ++
            "later year to the lesser of that year's limit and the first year's; a year under 51 weeks prorates the " ++
            "limit by days over 365. For association, a partnership is a corporation with 100 shares held by its " ++
            "members in their specified proportions (or by value), and an individual is a corporation the individual " ++
            "controls. Proven: an unassociated person with a full year has $1,500,000; a short year never raises the " ++
            "limit; a later full-length year never exceeds the first year's; an associated person with no agreement " ++
            "or allocation has nil; and a half-interest member holds 50 shares."
          lean := [``ExpensingGroups.Basis, ``ExpensingGroups.Basis.limit, ``ExpensingGroups.Year,
            ``ExpensingGroups.Year.limit, ``ExpensingGroups.withLimit, ``ExpensingGroups.deemedShares,
            ``ExpensingGroups.explain, ``ExpensingGroups.unassociated_full, ``ExpensingGroups.short_le,
            ``ExpensingGroups.later_le_first, ``ExpensingGroups.no_agreement_nil,
            ``ExpensingGroups.half_member, ``ExpensingGroups.explain_sound],
          uses := ["R209"] },
        { id := "R605", kind := .law, title := "The TFSA: contribution room, the excess TFSA amount and its tax", citation := "ITA 146.2(6), (9); 207.01(1); 207.02; 207.03"
          statement := "Unused TFSA contribution room at the end of a year is last year's room, plus last year's distributions, " ++
            "plus the dollar limit if the individual was 18 or older and resident, less the year's contributions " ++
            "(qualifying transfers, exempt contributions and specified distributions left out). The excess TFSA " ++
            "amount at any time is the year's contributions less last year's room, last year's distributions, the " ++
            "dollar limit if resident and the qualifying portions of this year's withdrawals; 207.02 taxes 1% of the " ++
            "highest excess in each month, and 207.03 1% a month of a non-resident's contribution. A TFSA trust is " ++
            "taxed only on business and non-qualified investment income, and after the holder's death only growth " ++
            "over the value at death is income. Proven: no room before 2009; a year's withdrawals come back as room " ++
            "the next year; a non-resident gets no new room; contributions within the allowance give no excess; a " ++
            "withdrawal at least as large as the excess clears it and none increases it; a trust with only other " ++
            "income has nothing taxable; and a payment within the value at death is not income."
          lean := [``TaxFreeSavings.dollarLimit, ``TaxFreeSavings.roomAtEnd, ``TaxFreeSavings.excess,
            ``TaxFreeSavings.apply, ``TaxFreeSavings.monthlyExcess, ``TaxFreeSavings.tax,
            ``TaxFreeSavings.nonResidentTax, ``TaxFreeSavings.TrustYear.taxable, ``TaxFreeSavings.afterDeath,
            ``TaxFreeSavings.explain, ``TaxFreeSavings.round_halfway, ``TaxFreeSavings.no_room_before,
            ``TaxFreeSavings.distributions_restored, ``TaxFreeSavings.nonresident_no_new_room,
            ``TaxFreeSavings.within_allowance, ``TaxFreeSavings.distribution_clears,
            ``TaxFreeSavings.distribution_reduces, ``TaxFreeSavings.trust_exempt,
            ``TaxFreeSavings.within_value_at_death, ``TaxFreeSavings.explain_sound],
          uses := [] },
        { id := "R606", kind := .law, title := "The RESP: payments out, accumulated income payments and excess contributions", citation := "ITA 146.1(5) to (7.2); 204.9(1); 204.91(1); 204.94(2)"
          statement := "Educational assistance payments and accumulated income payments are income, less excluded amounts; " ++
            "refunds of contributions are not. Accumulated income payments also bear Part X.5 tax of 20% (12% where " ++
            "Quebec taxes them too) after an offset for RRSP deductions limited to $50,000 over a lifetime. A " ++
            "beneficiary's contributions from all subscribers above the lifetime limit ($50,000 after 2006) are an " ++
            "excess amount, shared among subscribers in proportion to their contributions, and each subscriber pays " ++
            "1% a month on the unwithdrawn excess. An RESP trust is taxed only on non-qualified investments. Proven: " ++
            "a refund of contributions is not income; educational assistance payments carry no Part X.5 tax; a " ++
            "payment rolled into an RDSP is neither; the offset is bounded by the RRSP deduction and what is left of " ++
            "$50,000; contributions within the limit give no excess; a share never exceeds the excess; withdrawing " ++
            "the excess stops the tax."
          lean := [``EducationSavings.Payment, ``EducationSavings.Recipient, ``EducationSavings.inclusion,
            ``EducationSavings.includedAips, ``EducationSavings.offset, ``EducationSavings.rate,
            ``EducationSavings.partX5, ``EducationSavings.lifetimeLimit, ``EducationSavings.excessAmount,
            ``EducationSavings.share, ``EducationSavings.monthTax, ``EducationSavings.TrustYear.taxable,
            ``EducationSavings.explain, ``EducationSavings.refund_not_income,
            ``EducationSavings.eap_no_partX5, ``EducationSavings.rdsp_transfer, ``EducationSavings.offset_le,
            ``EducationSavings.offset_le_rrsp, ``EducationSavings.limit_after_2006,
            ``EducationSavings.within_limit, ``EducationSavings.share_le, ``EducationSavings.withdrawn_no_tax,
            ``EducationSavings.trust_exempt, ``EducationSavings.explain_sound],
          uses := [] },
        { id := "R70", kind := .law, title := "A corporation's year, to taxable income and tax", citation := "ITA 2(2); 3; 110.1; 111(1), (8); 112(1); 125(7); 129(4)"
          statement := "A corporation's income from active business, personal services business, property and dividends " ++
            "received, with its net taxable capital gains (a 55(2) dividend as a gain); taxable income after gifts, the " ++
            "112(1) deduction and losses (other years' non-capital losses oldest first); the year's own non-capital loss; " ++
            "aggregate investment income, leaving out the deducted dividends, and adjusted aggregate investment income for " ++
            "the business limit; then Part I, Part IV (less losses claimed) and Part III.1 tax, the dividend refund, the " ++
            "pool and the capital dividend account. Proven: taxable income never exceeds income; 112(1) never deducts more " ++
            "than income includes; a deductible dividend 55(2) does not reach is not investment income; a year with a " ++
            "non-capital loss has no taxable income; and a loss claimed against Part IV tax plus what carries forward is the loss."
          lean := [``CorporateYear.income, ``CorporateYear.taxableIncome, ``CorporateYear.aggregateInvestmentIncome,
            ``CorporateYear.ratesFacts, ``CorporateYear.refundableFacts, ``CorporateYear.gripFacts, ``CorporateYear.cdaFacts,
            ``CorporateYear.netTax, ``CorporateYear.taxableIncome_le_income, ``CorporateYear.dividendDeduction_le,
            ``CorporateYear.deductible_dividend_not_investment_income, ``CorporateYear.nonCapitalLossDeduction,
            ``CorporateYear.nonCapitalLoss, ``CorporateYear.nonCapitalLossesForward, ``CorporateYear.loss_year_no_taxable_income,
            ``CorporateYear.partIVOwnClaim, ``CorporateYear.partIVCarriedClaim, ``CorporateYear.own_loss_conserved,
            ``CorporateYear.adjustedAggregateInvestmentIncome, ``CorporateYear.businessLimit],
          uses := ["R8", "R9", "R23", "R26", "R44", "R45", "R47", "R69", "R71", "R72"] },
        { id := "R87", kind := .law, title := "The student loan interest credit", citation := "ITA 118.62"
          statement := "Interest paid on government student loans in the year, or in the five years before and not yet used, " ++
            "gives a credit at the lowest rate; what the year's tax cannot absorb carries forward. Interest paid under a " ++
            "judgment does not count. Proven: never more claimed than available, claimed plus carried is what was " ++
            "available, and judgment interest is excluded."
          lean := [``StudentLoanInterest.availableTotal, ``StudentLoanInterest.claimed, ``StudentLoanInterest.credit,
            ``StudentLoanInterest.carriedForward, ``StudentLoanInterest.claimed_le, ``StudentLoanInterest.claimed_plus_carried,
            ``StudentLoanInterest.judgment_excluded] },
        { id := "R94", kind := .law, title := "RRSPs: the deduction, earned income, withdrawals", citation := "ITA 146(1), (5), (5.1), (8), (8.3), (8.6)"
          statement := "The RRSP deduction limit is the unused room, plus the lesser of the year's dollar limit and 18% of last " ++
            "year's earned income less the pension adjustment, plus the PAR, less the PSPA; premiums to one's own and to " ++
            "spousal plans are deducted within it as claimed, the rest carried forward. Withdrawals are income, and from a " ++
            "spousal plan the contributor's to the extent of three years' contributions. Proven: never more than the " ++
            "premiums, nor than the limit."
          lean := [``RRSP.EarnedIncome.amount, ``RRSP.nextRoom, ``RRSP.no_earned_income, ``RRSP.newRoom, ``RRSP.limit, ``RRSP.available, ``RRSP.deduction, ``RRSP.unusedAtEnd, ``RRSP.undeducted,
            ``RRSP.deduction_le_premiums, ``RRSP.deduction_le_limit, ``RRSP.Withdrawal.included, ``RRSP.Withdrawal.attributed,
            ``RRSP.Withdrawal.annuitant, ``RRSP.Withdrawal.split] },
        { id := "R35", kind := .law, title := "An individual's year, to taxable income and tax", citation := "ITA 2(2); 3; 111(1)(b); 110.6; 117(2)"
          statement := "Income from sources (employment and business, dividends with the gross-up, recapture, attributed " ++
            "income), net taxable capital gains, less terminal and other losses; then taxable income, after the net capital " ++
            "loss deduction and the capital gains deduction (which the former reduces). Proven: taxable income never exceeds " ++
            "income, and the capital gains deduction never exceeds the net taxable capital gains."
          lean := [``IndividualYear.incomeFacts, ``IndividualYear.taxableIncome, ``IndividualYear.capitalGainsDeduction,
            ``IndividualYear.federalTax, ``IndividualYear.personalCredit, ``IndividualYear.donationCredit, ``IndividualYear.interestDeduction, ``IndividualYear.medicalCredit, ``IndividualYear.disabilityCredit, ``IndividualYear.ageAndPensionCredits, ``IndividualYear.oasRecovery, ``IndividualYear.employmentCredits, ``IndividualYear.amounts, ``IndividualYear.smallCredits, ``IndividualYear.tuitionCredits, ``IndividualYear.supportDeducted, ``IndividualYear.childCareDeduction, ``IndividualYear.movingDeduction, ``IndividualYear.standbyBenefits, ``IndividualYear.shareholderBenefitIncome, ``IndividualYear.stockOptionDeduction, ``IndividualYear.studentLoanCredit, ``IndividualYear.rrspDeduction, ``IndividualYear.earnedIncome,
            ``IndividualYear.taxable_le_income, ``IndividualYear.capital_gains_deduction_le],
          uses := ["R8", "R9", "R19", "R21", "R22", "R24", "R40", "R41", "R42", "R43", "R49", "R50", "R51", "R52", "R53", "R55", "R56", "R57", "R58", "R59", "R60", "R61", "R62", "R65", "R68", "R87", "R94"] },
        { id := "R48", kind := .law, title := "The minimum tax", citation := "ITA 127.5; 127.51; 127.52(1); 127.531; 120.2"
          statement := "An individual pays at least 20.5% of adjusted taxable income over the 117(2)(d) threshold, less half " ++
            "the personal credits and 4/5 of the donation credit; adjusted taxable income counts capital gains in full (3/10 " ++
            "on gifts of listed securities), drops the dividend gross-up and allows 7/5 of the capital gains deduction. " ++
            "Minimum tax paid is recovered over the next seven years (120.2). Proven: it never lowers tax, does not apply " ++
            "within the exemption, and recovery never takes tax below the minimum amount."
          lean := [``MinimumTax.adjustedTaxableIncome, ``MinimumTax.minimumAmount, ``MinimumTax.taxPayable,
            ``MinimumTax.recovery, ``MinimumTax.regular_le, ``MinimumTax.within_exemption, ``MinimumTax.split,
            ``MinimumTax.recovery_floor], uses := ["R35"] },
        { id := "R11", kind := .law, title := "The principal residence exemption", citation := "ITA 40(2)(b); 54 \"principal residence\""
          statement := "A home is the principal residence for a year if owned, ordinarily inhabited by the family (or covered by " ++
            "a 45(2) or (3) election, for at most four years: (d)), designated, and not blocked by another family-unit " ++
            "designation; the gain is A − A × B / C " ++
            "− D, so with the \"plus one\" a home designated for all but one of its years is fully exempt (proven)."
          lean := [``PrincipalResidence.principalResidence, ``PrincipalResidence.gain, ``PrincipalResidence.exempt_of_b_ge_c,
            ``PrincipalResidence.exempt_le, ``PrincipalResidence.paraD, ``CapitalGains.ofPrincipalResidence],
          uses := ["R8", "R16"] },
        { id := "R2", kind := .law, title := "Cost of the substituted property", citation := "ITA 53(1)(f)"
          statement := "The superficial loss, less any amount described in subparagraph 53(1)(f)(ii), is added to the cost " ++
            "of the substituted property in computing its adjusted cost base."
          lean := [``CostAddition.rule, ``CostAddition.addition, ``CostAddition.cost_le_adjustedCostBase],
          uses := ["Pa+"] } ] },
    { heading := "Not yet formalized"
      text := ["These statements are part of the analysis but have no Lean behind them yet. Anything resting on them says so."]
      nodes := [
        { id := "N1", kind := .law, title := "Inputs decided by other provisions",
          statement := "Who is a contributor to a trust, a loss " ++
            "restriction event (section 251.2), and whether paragraph 40(2)(e.1) or subsection 40(3.4) or 69(5) applies " ++
            "are taken as facts. So is the amount in subparagraph 53(1)(f)(ii) (subsections 112(3) to (3.2))."
          uses := ["Pa", "Pe", "Pf", "Ph", "R1", "R2", "R3"] },
        { id := "N2", kind := .law, title := "How much is \"to the extent that\"", citation := "ITA 40(2)(g)(i)"
          statement := "Where only part of a loss is a superficial loss (for example, fewer shares acquired than sold), the amount " ++
            "made nil is not computed. The Act gives no formula."
          uses := ["G1"] },
        { id := "N4", kind := .law, title := "Inputs for subparagraphs (ii) to (iv)", citation := "ITA 40(2)(g)"
          statement := "Whether subsection 50(2) applies to a debt (computed by R5 where its facts are given), arm's length " ++
            "dealing between unrelated persons (a question of fact " ++
            "under 251(1)(c)), and the ordinary meaning of " ++
            "personal-use property beyond the three categories its definition includes are taken as facts or judgment calls."
          uses := ["G2", "G3", "R4", "R5"] } ] } ]

end Canteen.Blueprints.SuperficialLoss
