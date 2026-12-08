/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicColorFactory"
import "TouchButtonLocationHelper"
import "DisplayInfoSingleton"
import "CommonButtons"
import "Rectangle"
import "PointFactory"
import "MultipleScrollSelectionHorizontalForm"
import "FormTypeFactory"
import "ScrollSelectionForm"
import "ABCustomItem"

public class RTSScrollSelectionFormFactory : JObject
{
public:

   RTSScrollSelectionFormFactory jinit_RTSScrollSelectionFormFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void RTSScrollSelectionFormFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ScrollSelectionForm RTSScrollSelectionFormFactory_getInstance2(JString formLabel, ABCustomItem * items)
{
      CommonButtons jtemp1;
      PointFactory jtemp2;
      CommonButtons jtemp3;
      FormTypeFactory jtemp4;
        BasicColorFactory basicColorFactory;
        TouchButtonLocationHelper touchButtonLocationHelper;
        DisplayInfoSingleton displayInfo;
        int menuX;
        int width;
        Rectangle menuRectangle;
        basicColorFactory = BasicColorFactory_getInstance();
        touchButtonLocationHelper = (TouchButtonLocationHelper { }).jinit_TouchButtonLocationHelper_0();
        displayInfo = DisplayInfoSingleton_getInstance();
        jtemp1 = CommonButtons_getInstance();
        menuX = jtemp1.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        width = displayInfo.getLastWidth() - (menuX * 2);
        jtemp2 = PointFactory_getInstance();
        jtemp3 = CommonButtons_getInstance();
        menuRectangle = (Rectangle { }).jinit_Rectangle_3(jtemp2.createXY(menuX, 16), width, jtemp3.STANDARD_BUTTON_SIZE);
        jtemp4 = FormTypeFactory_getInstance();
        return MultipleScrollSelectionHorizontalForm_createForm_7(formLabel, (void *)(items), menuRectangle, jtemp4.HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE);
}


