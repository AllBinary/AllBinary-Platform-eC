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
// package org.allbinary.business.user.commerce.shipping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShippingMethodsInterface"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "ShippingInterface"
import "ShippingMethodsFactory"
import "AbeClientInformationInterface"
import "StoreFrontInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class ShippingMethods : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicArrayList shippingVector;
   JObject defaultShippingMethodInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ShippingMethodsInterface") || JObject::jimplements(jname);
   }

   void jfields_ShippingMethods()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ShippingMethods jinit_ShippingMethods_2(JObject abeClientInformation, JObject storeFrontInterface)
   {
      ShippingMethodsFactory jtemp1;
      ShippingMethodsFactory jtemp2;
      jinit_JObject_0();
      jfields_ShippingMethods();
      {
        jtemp1 = (ShippingMethodsFactory { }).jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface);
        this.defaultShippingMethodInterface = jtemp1.getDefaultInstance();
        jtemp2 = (ShippingMethodsFactory { }).jinit_ShippingMethodsFactory_2(abeClientInformation, storeFrontInterface);
        this.shippingVector = jtemp2.getInstance();
      }
      return this;
   }
   virtual BasicArrayList get_()
   {
        return this.shippingVector;
   }
   virtual JObject getShippingInterface(JString name)
   {
      LogConfigTypeFactory jtemp3;
        JObject shipping;
        int size;
        JString error;
        shipping = null;
        size = this.shippingVector.size();
        { int index; for (index = 0; index < size; index++) {
            shipping = ((JObject)(this.shippingVector.get_(index)));
            if (name.compareTo(((JString)((void * (*)(void *))JR_method(shipping, "getName"))(shipping))) == 0) {
                return shipping;
            }
        } }
        error = JR_concat(JR_ofString(JR_lit("Error Finding Shipping: ")), JR_ofString(name));
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SHIPPINGERROR)) {
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, JR_lit("getShippingInterface(String name)"));
        }
        JR_throw((Exception { }).jinit_Exception_1(error));
   }
   virtual JObject getDefault()
   {
        return this.defaultShippingMethodInterface;
   }
};


void ShippingMethods_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


