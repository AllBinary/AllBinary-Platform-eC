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
import "ProgressActivityInterface"

public class NullProgressActivity : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProgressActivityInterface") || JObject::jimplements(jname);
   }

   NullProgressActivity jinit_NullProgressActivity_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void runOnUiThread(JObject action)
   {
   }
   virtual void onDismissTitleProgressBar()
   {
   }
   virtual void onShowTitleProgressBar(int value, bool indeterminate)
   {
   }
   virtual void onTitleProgressBarSetProgress(int value)
   {
   }
};

NullProgressActivity NullProgressActivity_NULL_PROGRESS_ACTIVITY;

void NullProgressActivity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullProgressActivity_NULL_PROGRESS_ACTIVITY = (NullProgressActivity { }).jinit_NullProgressActivity_0();
}


