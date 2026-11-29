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
// package org.allbinary.logic.system.os
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OperatingSystemInterface"
import "CharacterSet"
import "SystemProperties"
import "StringValidationUtil"
import "StringUtil"
import "CommonSeps"
import "StringMaker"

public class GenericOperatingSystem : JObject
{
public:
   JString osName;
   JString osArch;
   JString osVersion;
   CharacterSet characterSet;
   bool scalable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OperatingSystemInterface") || JObject::jimplements(jname);
   }

   void jfields_GenericOperatingSystem()
   {
    this.characterSet = (CharacterSet { }).jinit_CharacterSet_0();
    this.scalable = false;
   }
   GenericOperatingSystem jinit_GenericOperatingSystem_0()
   {
      StringUtil jtemp1;
      jinit_JObject_0();
      jfields_GenericOperatingSystem();
      {
        SystemProperties systemProperties;
        StringValidationUtil stringValidationUtil;
        JString EMPTY_STRING;
        systemProperties = SystemProperties_getInstance();
        stringValidationUtil = StringValidationUtil_getInstance();
        jtemp1 = StringUtil_getInstance();
        EMPTY_STRING = jtemp1.EMPTY_STRING;
        if (stringValidationUtil.isEmpty(systemProperties.getName())) {
            this.osName = EMPTY_STRING;
        } else {
            this.osName = systemProperties.getName();
        }
        if (stringValidationUtil.isEmpty(systemProperties.getArch())) {
            this.osArch = EMPTY_STRING;
        } else {
            this.osArch = systemProperties.getArch();
        }
        if (stringValidationUtil.isEmpty(systemProperties.getVersion())) {
            this.osVersion = EMPTY_STRING;
        } else {
            this.osVersion = systemProperties.getVersion();
        }
      }
      return this;
   }
   virtual JString getName()
   {
        return this.osName;
   }
   virtual JString getVersion()
   {
        return this.osVersion;
   }
   virtual JString getArch()
   {
        return this.osArch;
   }
   virtual CharacterSet getCharacterSet()
   {
        return this.characterSet;
   }
   virtual bool isOverScan()
   {
        return false;
   }
   virtual int getOverScanXPercent()
   {
        return 100;
   }
   virtual int getOverScanYPercent()
   {
        return 100;
   }
   virtual bool isScalable()
   {
        return this.scalable;
   }
   virtual bool isAutoHide()
   {
        return false;
   }
   virtual JString toString()
   {
      CommonSeps jtemp2;
      StringUtil jtemp3;
        JString NEW_LINE;
        StringMaker osBuffer;
        jtemp2 = CommonSeps_getInstance();
        NEW_LINE = jtemp2.NEW_LINE;
        osBuffer = (StringMaker { }).jinit_StringMaker_0();
        osBuffer.append(JR_lit("Operating System Info: \n"));
        osBuffer.append(this.getName());
        osBuffer.append(NEW_LINE);
        osBuffer.append(this.getArch());
        osBuffer.append(NEW_LINE);
        osBuffer.append(this.getVersion());
        osBuffer.append(NEW_LINE);
        jtemp3 = StringUtil_getInstance();
        osBuffer.append(jtemp3.toString1(this.getCharacterSet()));
        osBuffer.append(NEW_LINE);
        return osBuffer.toString();
   }
};


void GenericOperatingSystem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


