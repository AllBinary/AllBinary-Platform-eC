/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicUserRoleFactory"
import "UserRoleB"
import "UserRole"
import "AdminUserFactory"
import "UserFactory"
import "SubscriberUserFactory"
import "WholesaleUserFactory"
import "StoreAdminUserFactory"
import "ProductStoreAdminUserFactory"
import "CustomerStoreAdminUserFactory"
import "PaymentStoreAdminUserFactory"
import "OrderStoreAdminUserFactory"
import "WebStoreAdminUserFactory"
import "ReviewOrderStoreAdminUserFactory"
import "ShipOrderStoreAdminUserFactory"
import "AdjustOrderStoreAdminUserFactory"
import "WorkflowEditorWebStoreAdminUserFactory"
import "WizardWebStoreAdminUserFactory"
import "ViewEditorWebStoreAdminUserFactory"

public class UserRoleFactory : JObject
{
public:
   BasicUserRoleFactory basicUserRoleFactory;
   UserRole INSTALLER;
   UserRole ADMINISTRATOR;
   UserRole CUSTOMER;
   UserRole SUBSCRIBERCUSTOMER;
   UserRole WHOLESALECUSTOMER;
   UserRole STOREMANAGER;
   UserRole PRODUCTMANAGER;
   UserRole CUSTOMERMANAGER;
   UserRole PAYMENTMANAGER;
   UserRole ORDERMANAGER;
   UserRole WEBMANAGER;
   UserRole REVIEWER;
   UserRole SHIPPING;
   UserRole ADJUSTER;
   UserRole WORKFLOWEDITOR;
   UserRole WIZARD;
   UserRole VIEWEDITOR;

   void jfields_UserRoleFactory()
   {
    this.basicUserRoleFactory = BasicUserRoleFactory_getInstance();
    this.INSTALLER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.INSTALLER, null);
    this.ADMINISTRATOR = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.ADMINISTRATOR, (AdminUserFactory { }).jinit_AdminUserFactory_0());
    this.CUSTOMER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.CUSTOMER, (UserFactory { }).jinit_UserFactory_0());
    this.SUBSCRIBERCUSTOMER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.SUBSCRIBERCUSTOMER, (SubscriberUserFactory { }).jinit_SubscriberUserFactory_0());
    this.WHOLESALECUSTOMER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.WHOLESALECUSTOMER, (WholesaleUserFactory { }).jinit_WholesaleUserFactory_0());
    this.STOREMANAGER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.STOREMANAGER, (StoreAdminUserFactory { }).jinit_StoreAdminUserFactory_0());
    this.PRODUCTMANAGER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.PRODUCTMANAGER, (ProductStoreAdminUserFactory { }).jinit_ProductStoreAdminUserFactory_0());
    this.CUSTOMERMANAGER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.CUSTOMERMANAGER, (CustomerStoreAdminUserFactory { }).jinit_CustomerStoreAdminUserFactory_0());
    this.PAYMENTMANAGER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.PAYMENTMANAGER, (PaymentStoreAdminUserFactory { }).jinit_PaymentStoreAdminUserFactory_0());
    this.ORDERMANAGER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.ORDERMANAGER, (OrderStoreAdminUserFactory { }).jinit_OrderStoreAdminUserFactory_0());
    this.WEBMANAGER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.WEBMANAGER, (WebStoreAdminUserFactory { }).jinit_WebStoreAdminUserFactory_0());
    this.REVIEWER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.REVIEWER, (ReviewOrderStoreAdminUserFactory { }).jinit_ReviewOrderStoreAdminUserFactory_0());
    this.SHIPPING = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.SHIPPING, (ShipOrderStoreAdminUserFactory { }).jinit_ShipOrderStoreAdminUserFactory_0());
    this.ADJUSTER = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.ADJUSTER, (AdjustOrderStoreAdminUserFactory { }).jinit_AdjustOrderStoreAdminUserFactory_0());
    this.WORKFLOWEDITOR = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.WORKFLOWEDITOR, (WorkflowEditorWebStoreAdminUserFactory { }).jinit_WorkflowEditorWebStoreAdminUserFactory_0());
    this.WIZARD = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.WIZARD, (WizardWebStoreAdminUserFactory { }).jinit_WizardWebStoreAdminUserFactory_0());
    this.VIEWEDITOR = (UserRoleB { }).jinit_UserRoleB_2(this.basicUserRoleFactory.VIEWEDITOR, (ViewEditorWebStoreAdminUserFactory { }).jinit_ViewEditorWebStoreAdminUserFactory_0());
   }

   UserRoleFactory jinit_UserRoleFactory_0()
   {
      jinit_JObject_0();
      jfields_UserRoleFactory();
      return this;
   }
};

UserRoleFactory UserRoleFactory_instance;

void UserRoleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserRoleFactory_instance = (UserRoleFactory { }).jinit_UserRoleFactory_0();
}

UserRoleFactory UserRoleFactory_getInstance()
{
        return (UserRoleFactory_jclinit(), UserRoleFactory_instance);
}


