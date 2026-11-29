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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DisplayInfoSingleton"
import "PointFactory"
import "Rectangle"

public class FormUtil : JObject
{
public:

   FormUtil jinit_FormUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Rectangle createFormRectangle()
   {
        DisplayInfoSingleton displayInfo;
        PointFactory pointFactory;
        Rectangle rectangle;
        displayInfo = DisplayInfoSingleton_getInstance();
        pointFactory = PointFactory_getInstance();
        rectangle = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(30, 10), displayInfo.getLastWidth() - 30, displayInfo.getLastHeight() - 35);
        return rectangle;
   }
};

FormUtil FormUtil_instance;

void FormUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FormUtil_instance = (FormUtil { }).jinit_FormUtil_0();
}

FormUtil FormUtil_getInstance()
{
        return (FormUtil_jclinit(), FormUtil_instance);
}


