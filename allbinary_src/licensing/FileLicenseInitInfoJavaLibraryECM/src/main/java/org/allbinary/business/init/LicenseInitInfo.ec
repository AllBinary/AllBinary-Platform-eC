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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "DebugFactory"
import "NoDebug"

public class LicenseInitInfo : JObject
{
public:
   JString id;
   BasicArrayList serverVector;

   void jfields_LicenseInitInfo()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.id = jtemp1.EMPTY_STRING;
    this.serverVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   LicenseInitInfo jinit_LicenseInitInfo_0()
   {
      jinit_JObject_0();
      jfields_LicenseInitInfo();
      {
      }
      return this;
   }
   virtual JString getLicenseId()
   {
        return this.id;
   }
   virtual JString getServer(int index)
   {
        return ((JString)(this.serverVector.objectArray[JR_index((void *)(this.serverVector.objectArray), index)]));
   }
   virtual int getNumberOfServers()
   {
        return this.serverVector.size();
   }
   virtual void setLicenseId(JString value)
   {
        this.id = value;
   }
   virtual void clearServers()
   {
        this.serverVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   virtual void setServer(JString value, int index)
   {
        this.serverVector.addAt(index, value);
   }
   virtual void addServer(JString value)
   {
        this.serverVector.add(value);
   }
   virtual BasicArrayList getServerList()
   {
        return this.serverVector;
   }
   virtual void setServerList(BasicArrayList servers)
   {
        if (DebugFactory_getInstance() == NoDebug_getInstance()) {
            this.serverVector = servers;
        }
   }
};


void LicenseInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


