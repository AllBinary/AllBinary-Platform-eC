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
// package org.allbinary.logic.system.security.licensing.registration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class RegistrationConfiguration : JObject
{
public:
   JString registrationCode;
   JString NAME;

   void jfields_RegistrationConfiguration()
   {
    this.registrationCode = JR_lit("No Registration Code");
    this.NAME = JR_lit("registrationid");
   }
   RegistrationConfiguration jinit_RegistrationConfiguration_0()
   {
      jinit_JObject_0();
      jfields_RegistrationConfiguration();
      {
      }
      return this;
   }
   void read()
   {
   }
   virtual void write()
   {
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("Registration Code: "));
        jtemp1 = jtemp2.append(this.getRegistrationCode());
        return jtemp1.toString();
   }
   virtual void setRegistrationCode(JString registrationCode)
   {
        this.registrationCode = registrationCode;
   }
   virtual JString getRegistrationCode()
   {
        return this.registrationCode;
   }
};

RegistrationConfiguration RegistrationConfiguration_SINGLETON;

void RegistrationConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RegistrationConfiguration_SINGLETON = (RegistrationConfiguration { }).jinit_RegistrationConfiguration_0();
}

RegistrationConfiguration RegistrationConfiguration_getInstance()
{
        return (RegistrationConfiguration_jclinit(), RegistrationConfiguration_SINGLETON);
}


