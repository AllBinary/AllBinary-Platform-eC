/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ProgressEndListener : JObject
{
public:

   ProgressEndListener jinit_ProgressEndListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onEndEvent()
   {
   }
};

ProgressEndListener ProgressEndListener_instance;

void ProgressEndListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ProgressEndListener_instance = (ProgressEndListener { }).jinit_ProgressEndListener_0();
}


