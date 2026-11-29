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
// package org.allbinary.android.activity
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "KeyInputViewCompositeInterface"
import "View"

public class NullKeyInputViewComposite : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "KeyInputViewCompositeInterface") || !strcmp(jname, "ViewCompositeInterface") || JObject::jimplements(jname);
   }

   NullKeyInputViewComposite jinit_NullKeyInputViewComposite_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setKeyInputView(View keyInputView)
   {
   }
   virtual View getRootView()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual View getView()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void runOnUiThread(JObject action)
   {
   }
};

NullKeyInputViewComposite NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITE;

void NullKeyInputViewComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITE = (NullKeyInputViewComposite { }).jinit_NullKeyInputViewComposite_0();
}


