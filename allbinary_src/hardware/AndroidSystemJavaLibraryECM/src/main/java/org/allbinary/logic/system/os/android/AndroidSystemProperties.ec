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
// package org.allbinary.logic.system.os.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ResourceUtil"
import "CommonStrings"
import "Context"
import "StringUtil"
import "Build"

public class AndroidSystemProperties : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_AndroidSystemProperties()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   AndroidSystemProperties jinit_AndroidSystemProperties_1(Context context)
   {
      jinit_JObject_0();
      jfields_AndroidSystemProperties();
      {
      }
      return this;
   }
   virtual JString getDeviceId()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual JString getDeviceSoftwareVersion()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getLine1Number()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getNetworkCountryIso()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getNetworkOperator()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getNetworkOperatorName()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getSimCountryIso()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getSimOperator()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getSimOperatorName()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getSimSerialNumber()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getSubscriberId()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getVoiceMailAlphaTag()
   {
        return this.commonStrings.DISABLE;
   }
   virtual JString getVoiceMailNumber()
   {
        return this.commonStrings.DISABLE;
   }
   virtual int getNetworkType()
   {
        return -1;
   }
   virtual int getPhoneType()
   {
        return -1;
   }
   virtual JString getBoard()
   {
        return Build_BOARD;
   }
   virtual JString getBrand()
   {
        return Build_BRAND;
   }
   virtual JString getDevice()
   {
        return Build_DEVICE;
   }
   virtual JString getFingerprint()
   {
        return Build_FINGERPRINT;
   }
   virtual JString getHost()
   {
        return Build_HOST;
   }
   virtual JString getId()
   {
        return Build_ID;
   }
   virtual JString getModel()
   {
        return Build_MODEL;
   }
   virtual JString getProduct()
   {
        return Build_PRODUCT;
   }
   virtual JString getTags()
   {
        return Build_TAGS;
   }
   virtual int64 getTime()
   {
        return Build_TIME;
   }
   virtual JString getType()
   {
        return Build_TYPE;
   }
   virtual JString getUser()
   {
        return Build_USER;
   }
};

AndroidSystemProperties AndroidSystemProperties_SINGLETON;

void AndroidSystemProperties_jclinit()
{
   static bool jdone = false;
      ResourceUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = ResourceUtil_getInstance();
    
   AndroidSystemProperties_SINGLETON = (AndroidSystemProperties { }).jinit_AndroidSystemProperties_1(jtemp1.getContext());
}

AndroidSystemProperties AndroidSystemProperties_getInstance()
{
        return (AndroidSystemProperties_jclinit(), AndroidSystemProperties_SINGLETON);
}


