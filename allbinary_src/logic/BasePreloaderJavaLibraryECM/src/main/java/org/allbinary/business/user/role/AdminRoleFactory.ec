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
import "BasicArrayListD"
import "BasicArrayList"
import "BasicUserRoleFactory"

public class AdminRoleFactory : JObject
{
public:
   BasicArrayList adminRoles;
   BasicArrayList storeAdminRoles;
   BasicArrayList storeManagementRoles;
   BasicArrayList productManagementRoles;
   BasicArrayList reviewManagementRoles;
   BasicArrayList customerManagementRoles;
   BasicArrayList workflowManagementRoles;
   BasicArrayList orderManagementRoles;
   BasicArrayList adjusterManagementRoles;
   BasicArrayList shippingManagementRoles;
   BasicArrayList webManagementRoles;

   void jfields_AdminRoleFactory()
   {
    this.adminRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.storeAdminRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.storeManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.productManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.reviewManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.customerManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.workflowManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.orderManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.adjusterManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.shippingManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.webManagementRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   AdminRoleFactory jinit_AdminRoleFactory_0()
   {
      jinit_JObject_0();
      jfields_AdminRoleFactory();
      {
        BasicUserRoleFactory basicUserRoleFactory;
        basicUserRoleFactory = BasicUserRoleFactory_getInstance();
        this.adminRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.storeAdminRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.storeAdminRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.storeManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.CUSTOMERMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.ADJUSTER);
        this.storeManagementRoles.add(basicUserRoleFactory.PRODUCTMANAGER);
        this.storeManagementRoles.add(basicUserRoleFactory.REVIEWER);
        this.storeManagementRoles.add(basicUserRoleFactory.SHIPPING);
        this.productManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.productManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.productManagementRoles.add(basicUserRoleFactory.PRODUCTMANAGER);
        this.reviewManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.reviewManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.reviewManagementRoles.add(basicUserRoleFactory.REVIEWER);
        this.customerManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.customerManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.customerManagementRoles.add(basicUserRoleFactory.CUSTOMERMANAGER);
        this.workflowManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.workflowManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.workflowManagementRoles.add(basicUserRoleFactory.WORKFLOWEDITOR);
        this.orderManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.orderManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.adjusterManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.adjusterManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.adjusterManagementRoles.add(basicUserRoleFactory.ADJUSTER);
        this.shippingManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.shippingManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.shippingManagementRoles.add(basicUserRoleFactory.SHIPPING);
        this.webManagementRoles.add(basicUserRoleFactory.ADMINISTRATOR);
        this.webManagementRoles.add(basicUserRoleFactory.STOREMANAGER);
        this.webManagementRoles.add(basicUserRoleFactory.WEBMANAGER);
        this.webManagementRoles.add(basicUserRoleFactory.WORKFLOWEDITOR);
        this.webManagementRoles.add(basicUserRoleFactory.VIEWEDITOR);
      }
      return this;
   }
   virtual BasicArrayList getProductManagementRoles()
   {
        return this.productManagementRoles;
   }
   virtual BasicArrayList getAdminRoles()
   {
        return this.adminRoles;
   }
   virtual BasicArrayList getStoreAdminRoles()
   {
        return this.storeAdminRoles;
   }
   virtual BasicArrayList getStoreManagementRoles()
   {
        return this.storeManagementRoles;
   }
   virtual BasicArrayList getReviewManagementRoles()
   {
        return this.reviewManagementRoles;
   }
   virtual BasicArrayList getCustomerManagementRoles()
   {
        return this.customerManagementRoles;
   }
   virtual BasicArrayList getWorkflowManagementRoles()
   {
        return this.workflowManagementRoles;
   }
   virtual BasicArrayList getWebManagementRoles()
   {
        return this.webManagementRoles;
   }
   virtual BasicArrayList getShippingManagementRoles()
   {
        return this.shippingManagementRoles;
   }
   virtual BasicArrayList getAdjusterManagementRoles()
   {
        return this.adjusterManagementRoles;
   }
   virtual BasicArrayList getOrderManagementRoles()
   {
        return this.orderManagementRoles;
   }
};

AdminRoleFactory AdminRoleFactory_instance;

void AdminRoleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdminRoleFactory_instance = (AdminRoleFactory { }).jinit_AdminRoleFactory_0();
}

AdminRoleFactory AdminRoleFactory_getInstance()
{
        return (AdminRoleFactory_jclinit(), AdminRoleFactory_instance);
}


