/*
Table of Contents
1. Monitoring client list
2. Snapshot Client 
NOTES:
All organizations that are active and have a monitored population. all 365 cients
Add billing counts
*/

use FASLO
select distinct 
[Table Info]= '365 Monitoring',
o.Organization 
,max( o.OrganizationId ) as OrgID
,max (bc.CustomerNumber) as BillingAccountNumber
,max (bc.SourceSystem) as AccountType
,count (o.organization) as MonitoringCount
, max (ccc.CreditReportOrder) as CreditReportOrder
, Max (ccc.CreditFrequency) as CreditFrequency
, max (ccc.InvoluntaryLien) as InvlountaryLien
,max (ccc.VoluntaryLien) as VoluntaryLien
, max (ccc.TaxStatus) as TaxStatus
, max (ccc.EABasic) as EABasic
, max (ccc.AvmOrder) as AVMOrder
, MAX (ccc.creditfico) as FICO
, max (ccc.Monitoring) as Monitoring
, max (ccc.AuxRefresh) as AUX
, Max (ccc.HOA) as HOA
, max (ccc.BillingFrequency) as BillingFrequency
, max (ccc.CanGetFLVDocImage) as FLVDocImage
from  ProductOrderDetails as pod (nolock) 
inner join productorder as po (nolock) on po.ProductOrderID=pod.ProductOrderID
inner join Organization as o (nolock) on o.OrganizationId=po.OrganizationID
inner join ClientConfig as cc (nolock) on cc.OrganizationId=o.OrganizationId
inner join ClientClearConfig as ccc (nolock) on ccc.clientconfigid=cc.clientconfigid
right join billingcustomer as bc (nolock) on bc.OrganizationID=o.OrganizationID
right join BillingDetail as bd (nolock) on bc.CustomerNumber=bd.[Customer ID Value]
where 
pod.Status = 'monitoring'
and o.organization not like '%Test%' 
and o.organization not like '%CTA%'
and o.organization not like '%CLEAR LOT Test%'
and o.organization not like '%PIM Demo%'
and o.organizationid != 35
and o.organization not like '%CoreLogic Tax (PIM)%'
and po.ProductId = 23
group by o.organization
order by Organization asc

--snapshot clients

select distinct 
[Table Info]= 'Snapshot',
o.Organization 
,max( o.OrganizationId ) as OrgID
,max (bc.CustomerNumber) as BillingAccountNumber
,max (bc.SourceSystem) as AccountType
, max (ccc.CreditReportOrder) as CreditReportOrder
, Max (ccc.CreditFrequency) as CreditFrequency
, max (ccc.InvoluntaryLien) as InvlountaryLien
,max (ccc.VoluntaryLien) as VoluntaryLien
, max (ccc.TaxStatus) as TaxStatus
, max (ccc.EABasic) as EABasic
, max (ccc.AvmOrder) as AVMOrder
, MAX (ccc.creditfico) as FICO
, max (ccc.Monitoring) as Monitoring
, max (ccc.AuxRefresh) as AUX
, Max (ccc.HOA) as HOA
, max (ccc.BillingFrequency) as BillingFrequency
, max (ccc.CanGetFLVDocImage) as FLVDocImage
from  ProductOrderDetails as pod (nolock) 
inner join productorder as po (nolock) on po.ProductOrderID=pod.ProductOrderID
inner join Organization as o (nolock) on o.OrganizationId=po.OrganizationID
inner join ClientConfig as cc (nolock) on cc.OrganizationId=o.OrganizationId
inner join ClientClearConfig as ccc (nolock) on ccc.clientconfigid=cc.clientconfigid
right join billingcustomer as bc (nolock) on bc.OrganizationID=o.OrganizationID
where 
pod.Status = 'monitoring'
and o.organization not like '%Test%' 
and o.organization not like '%CTA%'
and o.organization not like '%CLEAR LOT Test%'
and o.organization not like '%PIM Demo%'
and o.organizationid != 35
and o.organization not like '%CoreLogic Tax (PIM)%'
and po.ProductId = 50
group by o.organization
order by Organization asc







