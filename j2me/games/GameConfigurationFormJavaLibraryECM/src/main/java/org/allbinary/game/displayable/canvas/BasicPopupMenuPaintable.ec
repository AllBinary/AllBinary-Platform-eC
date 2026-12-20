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
import "Paintable"
import "UpdateMyFontInterface"
import "BasicColorSetUtil"
import "DrawVerticalStringUtil"
import "BasicColor"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Rectangle"
import "Animation"
import "J2MEUtil"
import "RectangleFilledAnimation"
import "BasicColorFactory"
import "NullAnimationFactory"
import "Font"
import "Features"
import "OpenGLFeatureFactory"
import "AndroidUtil"
import "SWTUtil"
import "OpenGLFeatureUtil"
import "SWTJOGLProcessor"
import "Graphics"
import "GPoint"

public class BasicPopupMenuPaintable : Paintable
{
public:
   BasicColorSetUtil basicSetColorUtil;
   DrawVerticalStringUtil drawStringUtil;
   JString label;
   BasicColor foregroundBasicColor;
   MyFontProcessor myFontProcessor;
   Rectangle rectangle;
   int BORDER;
   int heightOffset;
   int offset;
   Animation animationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || Paintable::jimplements(jname);
   }

   void jfields_BasicPopupMenuPaintable()
   {
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    this.drawStringUtil = DrawVerticalStringUtil_getInstance();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
   }
   BasicPopupMenuPaintable jinit_BasicPopupMenuPaintable_3(Rectangle rectangle, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      BasicColorFactory jtemp1;
      NullAnimationFactory jtemp2;
      jinit_Paintable_0();
      jfields_BasicPopupMenuPaintable();
      {
        this.foregroundBasicColor = foregroundBasicColor;
        this.label = (BasicPopupMenuPaintable_jclinit(), BasicPopupMenuPaintable_NAME);
        this.rectangle = rectangle;
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
            jtemp2 = NullAnimationFactory_getFactoryInstance();
            this.animationInterface = jtemp2.getInstance1(0);
        } else {
            jtemp1 = BasicColorFactory_getInstance();
            this.animationInterface = (RectangleFilledAnimation { }).jinit_RectangleFilledAnimation_3(this.rectangle.getWidth(), this.rectangle.getHeight(), jtemp1.TRANSPARENT_GREY);
        }
        this.init(rectangle);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      OpenGLFeatureFactory jtemp3;
      OpenGLFeatureUtil jtemp4;
      SWTJOGLProcessor jtemp5;
        Font font;
        Features features;
        bool isOpenGL;
        int BORDER;
        font = graphics.getFont_0();
        features = Features_getInstance();
        jtemp3 = OpenGLFeatureFactory_getInstance();
        isOpenGL = features.isDefault(jtemp3.OPENGL);
        this.drawStringUtil.updateMeasurement(graphics, this.label);
        BORDER = 0;
        if (J2MEUtil_isHTML() || isOpenGL) {
            BORDER = MyFontProcessor_defaultCharWidth(font) / 2;
        } else if (AndroidUtil_isAndroid() || J2MEUtil_isJ2SE() || (SWTUtil_jclinit(), SWTUtil_isSWT)) {
            BORDER = MyFontProcessor_defaultCharWidth(font);
        } else {
            BORDER = MyFontProcessor_defaultCharWidth(font) * 2;
        }
        this.BORDER = BORDER;
        this.heightOffset = this.rectangle.getHeight() - (font.getHeight_0() * (BasicPopupMenuPaintable_jclinit(), BasicPopupMenuPaintable_NAME).length());
        jtemp4 = OpenGLFeatureUtil_getInstance();
        if (jtemp4.isAnyThreed()) {
            this.heightOffset -= font.getHeight_0() + 2;
            if (AndroidUtil_isAndroid()) {
                this.heightOffset = font.getHeight_0();
            } else {
                this.heightOffset -= font.getHeight_0() + 2;
            }
        }
        jtemp5 = SWTJOGLProcessor_getInstance();
        this.offset = (this.heightOffset >> 1) + ((jtemp5.isJOGL() ? 4 : 0));
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void init(Rectangle rectangle)
   {
        int width;
        int height;
        this.rectangle = rectangle;
        width = this.rectangle.getWidth();
        height = this.rectangle.getHeight();
        if (J2MEUtil_isJ2ME() || J2MEUtil_isHTML()) {
        } else {
            RectangleFilledAnimation rectangleFilledAnimation;
            rectangleFilledAnimation = ((RectangleFilledAnimation)(this.animationInterface));
            rectangleFilledAnimation.setWidth(width);
            rectangleFilledAnimation.setHeight(height);
        }
   }
   virtual void paint(Graphics graphics)
   {
        GPoint point;
        int x;
        int y;
        int width;
        int height;
        this.myFontProcessor.process(graphics);
        point = this.rectangle.getPoint();
        x = point.getX();
        y = point.getY();
        width = this.rectangle.getWidth();
        height = this.rectangle.getHeight();
        this.animationInterface.paintXY(graphics, x, y);
        this.basicSetColorUtil.setBasicColorP(graphics, this.foregroundBasicColor);
        this.drawStringUtil.paintVerticle(graphics, this.label, x + this.BORDER, y + this.offset, 0);
        graphics.drawRect_4_intintintint(x, y, width, height);
   }
};

JString BasicPopupMenuPaintable_NAME;

void BasicPopupMenuPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicPopupMenuPaintable_NAME = JR_lit("MENU");
}


