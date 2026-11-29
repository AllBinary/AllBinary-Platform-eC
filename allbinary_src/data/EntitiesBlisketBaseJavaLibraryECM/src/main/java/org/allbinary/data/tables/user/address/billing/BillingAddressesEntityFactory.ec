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
// package org.allbinary.data.tables.user.address.billing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BillingAddressesEntity"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "StreetAddressesEntity"

public class BillingAddressesEntityFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_BillingAddressesEntityFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BillingAddressesEntityFactory jinit_BillingAddressesEntityFactory_0()
   {
      jinit_JObject_0();
      jfields_BillingAddressesEntityFactory();
      {
      }
      return this;
   }
   virtual StreetAddressesEntity getInstance1(JString userName)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { StreetAddressesEntity jreturnValue = (BillingAddressesEntity { }).jinit_BillingAddressesEntity_1(userName); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.ENTITYFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

BillingAddressesEntityFactory BillingAddressesEntityFactory_instance;

void BillingAddressesEntityFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BillingAddressesEntityFactory_instance = (BillingAddressesEntityFactory { }).jinit_BillingAddressesEntityFactory_0();
}

BillingAddressesEntityFactory BillingAddressesEntityFactory_getInstance()
{
        return (BillingAddressesEntityFactory_jclinit(), BillingAddressesEntityFactory_instance);
}


