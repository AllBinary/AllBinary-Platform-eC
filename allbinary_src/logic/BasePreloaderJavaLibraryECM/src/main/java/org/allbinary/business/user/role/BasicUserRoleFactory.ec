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
import "BasicUserRole"

public class BasicUserRoleFactory : JObject
{
public:
   int64 INACTIVITYTIMEOUT;
   int64 CUSTOMERTIMEOUT;
   int64 CUSTOMERMAXSESSIONTIME;
   int64 MAXSESSIONTIME;
   BasicUserRole INSTALLER;
   BasicUserRole ADMINISTRATOR;
   BasicUserRole CUSTOMER;
   BasicUserRole SUBSCRIBERCUSTOMER;
   BasicUserRole WHOLESALECUSTOMER;
   BasicUserRole STOREMANAGER;
   BasicUserRole PRODUCTMANAGER;
   BasicUserRole CUSTOMERMANAGER;
   BasicUserRole PAYMENTMANAGER;
   BasicUserRole ORDERMANAGER;
   BasicUserRole WEBMANAGER;
   BasicUserRole REVIEWER;
   BasicUserRole SHIPPING;
   BasicUserRole ADJUSTER;
   BasicUserRole WORKFLOWEDITOR;
   BasicUserRole WIZARD;
   BasicUserRole VIEWEDITOR;

   void jfields_BasicUserRoleFactory()
   {
    this.INACTIVITYTIMEOUT = 360000000LL;
    this.CUSTOMERTIMEOUT = 360000000LL;
    this.CUSTOMERMAXSESSIONTIME = 360000000LL;
    this.MAXSESSIONTIME = 360000000LL;
    this.INSTALLER = (BasicUserRole { }).jinit_BasicUserRole_4(JR_lit("Installer"), 16, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.ADMINISTRATOR = (BasicUserRole { }).jinit_BasicUserRole_4(JR_lit("Administrator"), 0, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.CUSTOMER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("CustomerUser"), JR_lit("Customer User"), 1, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
    this.SUBSCRIBERCUSTOMER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("SubscriberUser"), JR_lit("Subscriber User"), 2, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
    this.WHOLESALECUSTOMER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("WholesaleUser"), JR_lit("Wholesale User"), 3, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
    this.STOREMANAGER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("StoreManager"), JR_lit("Store Manager"), 4, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.PRODUCTMANAGER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("ProductManager"), JR_lit("Product Manager"), 5, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.CUSTOMERMANAGER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("UserManager"), JR_lit("User Manager"), 6, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.PAYMENTMANAGER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("PaymentManager"), JR_lit("Payment Manager"), 7, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.ORDERMANAGER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("OrderManager"), JR_lit("Order Manager"), 8, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.WEBMANAGER = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("WebManager"), JR_lit("Web Manager"), 9, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.REVIEWER = (BasicUserRole { }).jinit_BasicUserRole_4(JR_lit("Reviewer"), 10, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.SHIPPING = (BasicUserRole { }).jinit_BasicUserRole_4(JR_lit("Shipping"), 11, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.ADJUSTER = (BasicUserRole { }).jinit_BasicUserRole_4(JR_lit("Adjuster"), 12, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.WORKFLOWEDITOR = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("WorkFlowEditor"), JR_lit("WorkFlow Editor"), 13, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.WIZARD = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("WizardUser"), JR_lit("Wizard User"), 14, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    this.VIEWEDITOR = (BasicUserRole { }).jinit_BasicUserRole_5(JR_lit("ViewEditor"), JR_lit("View Editor"), 15, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
   }

   BasicUserRoleFactory jinit_BasicUserRoleFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicUserRoleFactory();
      return this;
   }
};

BasicUserRoleFactory BasicUserRoleFactory_instance;

void BasicUserRoleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicUserRoleFactory_instance = (BasicUserRoleFactory { }).jinit_BasicUserRoleFactory_0();
}

BasicUserRoleFactory BasicUserRoleFactory_getInstance()
{
        return (BasicUserRoleFactory_jclinit(), BasicUserRoleFactory_instance);
}


