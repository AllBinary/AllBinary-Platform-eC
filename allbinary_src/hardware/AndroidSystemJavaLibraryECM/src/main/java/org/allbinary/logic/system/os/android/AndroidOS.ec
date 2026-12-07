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
import "GenericOperatingSystem"
import "StringMaker"
import "AndroidInfoFactory"
import "AndroidSystemProperties"
import "CommonSeps"

public class AndroidOS : GenericOperatingSystem
{
public:
   StringMaker stringBuffer;
   JString DEVICE_ID;
   JString DEVICE_SOFTWARE_VERSION;
   JString LINE_1_NUMBER;
   JString OUYA;

   void jfields_AndroidOS()
   {
    this.stringBuffer = (StringMaker { }).jinit_StringMaker_0();
    this.DEVICE_ID = JR_lit("DeviceId");
    this.DEVICE_SOFTWARE_VERSION = JR_lit("DeviceSoftwareVersion");
    this.LINE_1_NUMBER = JR_lit("Line1Number");
    this.OUYA = JR_lit("ouya");
   }
   AndroidOS jinit_AndroidOS_0()
   {
      AndroidInfoFactory jtemp1;
      jinit_GenericOperatingSystem_0();
      jfields_AndroidOS();
      {
        int SDK_VERSION;
        AndroidSystemProperties properties;
        CommonSeps commonStrings;
        jtemp1 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp1.getVersion();
        if (SDK_VERSION > 10) {
            this.scalable = true;
        }
        properties = AndroidSystemProperties_getInstance();
        commonStrings = CommonSeps_getInstance();
        this.stringBuffer.append(this.DEVICE_ID);
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getDeviceId());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(this.DEVICE_SOFTWARE_VERSION);
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getDeviceSoftwareVersion());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(this.LINE_1_NUMBER);
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getLine1Number());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("NetworkCountryIso"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getNetworkCountryIso());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("NetworkOperator"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getNetworkOperator());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("NetworkOperatorName"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getNetworkOperatorName());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("NetworkType"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.appendint(((int) properties.getNetworkType()));
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("PhoneType"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.appendint(((int) properties.getPhoneType()));
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("SimCountryIso"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getSimCountryIso());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("SimOperator"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getSimOperator());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("SimOperatorName"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getSimOperatorName());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("SimSerialNumber"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getSimSerialNumber());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("SubscriberId"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getSubscriberId());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("VoiceMailAlphaTag"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getVoiceMailAlphaTag());
        this.stringBuffer.append(commonStrings.SPACE);
        this.stringBuffer.append(JR_lit("VoiceMailNumber"));
        this.stringBuffer.append(commonStrings.EQUALS);
        this.stringBuffer.append(properties.getVoiceMailNumber());
        this.stringBuffer.append(commonStrings.SPACE);
      }
      return this;
   }
   virtual bool isOverScan()
   {
      JString jtemp2;
        AndroidSystemProperties properties;
        properties = AndroidSystemProperties_getInstance();
        
        jtemp2 = properties.getDevice().toLowerCase();
        if (jtemp2.indexOf_1(this.OUYA) >= 0) {
            return true;
        }
        return false;
   }
   virtual int getOverScanXPercent()
   {
        return 90;
   }
   virtual int getOverScanYPercent()
   {
        return 90;
   }
   virtual JString toString()
   {
      CommonSeps jtemp4;
        StringMaker osBuffer;
        osBuffer = (StringMaker { }).jinit_StringMaker_0();
        osBuffer.append(GenericOperatingSystem::toString());
        jtemp4 = CommonSeps_getInstance();
        osBuffer.append(jtemp4.SPACE);
        osBuffer.append(JR_lit("Other System Info: \n"));
        osBuffer.append(this.stringBuffer.toString());
        return osBuffer.toString();
   }
};


void AndroidOS_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


