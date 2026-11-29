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

public class LogConfigType : JObject
{
public:
   JString name;
   JString description;
   LogConfigType jinit_LogConfigType_2(JString name, JString description)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.description = description;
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


void LogConfigType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


