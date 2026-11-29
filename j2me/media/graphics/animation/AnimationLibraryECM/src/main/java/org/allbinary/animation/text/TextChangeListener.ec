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
// package org.allbinary.animation.text
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TextChangeListener : JObject
{
public:

   TextChangeListener jinit_TextChangeListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onMeasure()
   {
   }
};

TextChangeListener TextChangeListener_instance;

void TextChangeListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TextChangeListener_instance = (TextChangeListener { }).jinit_TextChangeListener_0();
}

TextChangeListener TextChangeListener_getInstance()
{
        return (TextChangeListener_jclinit(), TextChangeListener_instance);
}


