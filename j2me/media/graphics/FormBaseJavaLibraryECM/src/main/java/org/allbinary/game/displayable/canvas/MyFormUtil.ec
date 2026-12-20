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
import "LogUtil"
import "CommonStrings"
import "RectangleFactory"
import "Rectangle"
import "Font"
import "DisplayInfoSingleton"
import "Features"
import "OpenGLFeatureFactory"
import "SWTJOGLProcessor"
import "MyFontProcessor"
import "PointFactory"
import "Graphics"

public class MyFormUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Rectangle popupMenuRectangle;

   void jfields_MyFormUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.popupMenuRectangle = (RectangleFactory_jclinit(), RectangleFactory_SINGLETON);
   }

   MyFormUtil jinit_MyFormUtil_0()
   {
      jinit_JObject_0();
      jfields_MyFormUtil();
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      OpenGLFeatureFactory jtemp1;
      SWTJOGLProcessor jtemp2;
        Font font;
        DisplayInfoSingleton displayInfo;
        Features features;
        bool isOpenGL;
        int TOTAL_CHAR_WIDTH;
        int width;
        PointFactory pointFactory;
        font = graphics.getFont_0();
        displayInfo = DisplayInfoSingleton_getInstance();
        features = Features_getInstance();
        jtemp1 = OpenGLFeatureFactory_getInstance();
        isOpenGL = features.isDefault(jtemp1.OPENGL);
        jtemp2 = SWTJOGLProcessor_getInstance();
        TOTAL_CHAR_WIDTH = (jtemp2.isJOGL() && isOpenGL ? 2 : 3);
        width = MyFontProcessor_defaultStringWidth(font, TOTAL_CHAR_WIDTH);
        pointFactory = PointFactory_getInstance();
        if (displayInfo.getLastHeight() < 320) {
            this.popupMenuRectangle = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(0, 25), width, (font.getHeight_0() * 4) + 2);
        } else {
            this.popupMenuRectangle = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(0, displayInfo.getLastHalfHeight() - 70), width, (font.getHeight_0() * 5));
        }
   }
   virtual Rectangle getPopupMenuRectangle()
   {
        return this.popupMenuRectangle;
   }
};

MyFormUtil MyFormUtil_instance;

void MyFormUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyFormUtil_instance = (MyFormUtil { }).jinit_MyFormUtil_0();
}

MyFormUtil MyFormUtil_getInstance()
{
        return (MyFormUtil_jclinit(), MyFormUtil_instance);
}


