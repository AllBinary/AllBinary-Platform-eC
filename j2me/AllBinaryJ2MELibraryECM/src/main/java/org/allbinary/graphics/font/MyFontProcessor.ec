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
// package org.allbinary.graphics.font
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Font"
import "Graphics"

public class MyFontProcessor : JObject
{
public:

   MyFontProcessor jinit_MyFontProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void process(Graphics graphics)
   {
   }
};

MyFontProcessor MyFontProcessor_instance;

void MyFontProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyFontProcessor_instance = (MyFontProcessor { }).jinit_MyFontProcessor_0();
}

int MyFontProcessor_defaultCharWidth(Font font)
{
        return font.charWidth_1_char(((uint16) 'C'));
}

int MyFontProcessor_defaultStringWidth(Font font, int size)
{
        return MyFontProcessor_defaultCharWidth(font) * size;
}

MyFontProcessor MyFontProcessor_getInstance()
{
        return (MyFontProcessor_jclinit(), MyFontProcessor_instance);
}


