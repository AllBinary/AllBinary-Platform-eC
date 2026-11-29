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
// package org.allbinary.android.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VirtualKeyboard"
import "AndroidInfoFactory"
import "VirtualKeyboardAPI3"
import "VirtualKeyboardAPI1"
import "Activity"

public class VirtualKeyboardFactory : JObject
{
public:

   VirtualKeyboardFactory jinit_VirtualKeyboardFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

VirtualKeyboard VirtualKeyboardFactory_virtualKeyboard;

void VirtualKeyboardFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VirtualKeyboardFactory_virtualKeyboard = (VirtualKeyboard_jclinit(), VirtualKeyboard_NULL_VIRTUAL_KEYBOARD);
}

void VirtualKeyboardFactory_init(Activity activity)
{
      AndroidInfoFactory jtemp1;
        int SDK_VERSION;
        jtemp1 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp1.getVersion();
        if (SDK_VERSION <= 2) {
            VirtualKeyboardFactory_virtualKeyboard = (VirtualKeyboardAPI1 { }).jinit_VirtualKeyboardAPI1_1(activity);
        } else {
            VirtualKeyboardFactory_virtualKeyboard = (VirtualKeyboardAPI3 { }).jinit_VirtualKeyboardAPI3_1(activity);
        }
}

VirtualKeyboard VirtualKeyboardFactory_getInstance()
{
        return (VirtualKeyboardFactory_jclinit(), VirtualKeyboardFactory_virtualKeyboard);
}


