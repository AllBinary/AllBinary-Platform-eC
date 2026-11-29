/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EmulatorViewInterface"
import "MIDlet"
import "Displayable"

public class NullEmulatorView : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EmulatorViewInterface") || JObject::jimplements(jname);
   }

   NullEmulatorView jinit_NullEmulatorView_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setMidlet(MIDlet midlet)
   {
   }
   virtual void onEmulatorInitComplete(JObject midletActivity)
   {
   }
   virtual void onSetDisplayable(Displayable displayable)
   {
   }
};

NullEmulatorView NullEmulatorView_NULL_EMULATOR_VIEW;

void NullEmulatorView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullEmulatorView_NULL_EMULATOR_VIEW = (NullEmulatorView { }).jinit_NullEmulatorView_0();
}


