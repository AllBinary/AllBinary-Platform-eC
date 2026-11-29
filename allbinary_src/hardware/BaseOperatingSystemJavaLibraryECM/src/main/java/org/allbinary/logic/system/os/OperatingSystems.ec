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

public class OperatingSystems : JObject
{
public:
   JString LINUX;
   JString WINDOWS;
   JString SOLARIS;
   JString WINDOWS2000;
   JString WINDOWS_NT;
   JString WINDOWS_10;
   JString WINDOWS_11;
   JString WINDOWS_VISTA;
   JString WINDOWS_XP;
   JString ANDROID;
   JString HARMONY;
   bool unknownSpecificOSAllowed;

   void jfields_OperatingSystems()
   {
    this.LINUX = JR_lit("Linux");
    this.WINDOWS = JR_lit("Windows");
    this.SOLARIS = JR_lit("Solaris");
    this.WINDOWS2000 = JR_lit("Windows 2000");
    this.WINDOWS_NT = JR_lit("Windows NT");
    this.WINDOWS_10 = JR_lit("Windows 10");
    this.WINDOWS_11 = JR_lit("Windows 11");
    this.WINDOWS_VISTA = JR_lit("Windows Vista");
    this.WINDOWS_XP = JR_lit("Windows XP");
    this.ANDROID = this.LINUX;
    this.HARMONY = JR_lit("HarmonyOS");
    this.unknownSpecificOSAllowed = true;
   }
   OperatingSystems jinit_OperatingSystems_0()
   {
      jinit_JObject_0();
      jfields_OperatingSystems();
      {
      }
      return this;
   }
   virtual bool isUnknownSpecificOSAllowed()
   {
        return this.unknownSpecificOSAllowed;
   }
   virtual void setUnknownSpecificOSAllowed(bool aUnknownSpecificOSAllowed)
   {
        this.unknownSpecificOSAllowed = aUnknownSpecificOSAllowed;
   }
};

OperatingSystems OperatingSystems_instance;

void OperatingSystems_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OperatingSystems_instance = (OperatingSystems { }).jinit_OperatingSystems_0();
}

OperatingSystems OperatingSystems_getInstance()
{
        return (OperatingSystems_jclinit(), OperatingSystems_instance);
}


