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
// package org.allbinary.logic.communication.log.config.type
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"

public class LogConfigType : JObject
{
public:
   LogUtil logUtil;
   JString name;
   JString description;

   void jfields_LogConfigType()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LogConfigType jinit_LogConfigType_2(JString name, JString description)
   {
      jinit_JObject_0();
      jfields_LogConfigType();
      {
        this.name = name;
        this.description = description;
        (LogConfigType_jclinit(), LogConfigType_availableLogConfigTypes).add(this);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getDescription()
   {
        return this.description;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setDescription(JString value)
   {
        this.description = value;
   }
};

BasicArrayList LogConfigType_availableLogConfigTypes;

void LogConfigType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigType_availableLogConfigTypes = (BasicArrayListD { }).jinit_BasicArrayListD_0();
}


