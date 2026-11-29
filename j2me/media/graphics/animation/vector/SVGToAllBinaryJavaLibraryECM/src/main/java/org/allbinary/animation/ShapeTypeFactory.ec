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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShapeType"

public class ShapeTypeFactory : JObject
{
public:
   JString KEY_LINE;
   JString KEY_CIRCLE;
   JString KEY_RECTANGLE;
   JString KEY_RECT;
   ShapeType LINE;
   ShapeType CIRCLE;
   ShapeType RECTANGLE;

   void jfields_ShapeTypeFactory()
   {
    this.KEY_LINE = JR_lit("line");
    this.KEY_CIRCLE = JR_lit("circle");
    this.KEY_RECTANGLE = JR_lit("rectangle");
    this.KEY_RECT = JR_lit("rect");
   }
   ShapeTypeFactory jinit_ShapeTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_ShapeTypeFactory();
      {
        this.LINE = (ShapeType { }).jinit_ShapeType_1(this.KEY_LINE);
        this.CIRCLE = (ShapeType { }).jinit_ShapeType_1(this.KEY_CIRCLE);
        this.RECTANGLE = (ShapeType { }).jinit_ShapeType_1(this.KEY_RECTANGLE);
      }
      return this;
   }
};

ShapeTypeFactory ShapeTypeFactory_instance;

void ShapeTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShapeTypeFactory_instance = (ShapeTypeFactory { }).jinit_ShapeTypeFactory_0();
}

ShapeTypeFactory ShapeTypeFactory_getInstance()
{
        return (ShapeTypeFactory_jclinit(), ShapeTypeFactory_instance);
}


