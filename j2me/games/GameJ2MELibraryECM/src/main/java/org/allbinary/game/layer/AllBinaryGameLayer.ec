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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "ViewPositionEventListenerInterface"
import "OpenGLSurfaceChangedInterface"
import "CommonStrings"
import "BasicColorSetUtil"
import "BasicColorFactory"
import "BasicColor"
import "SWTUtil"
import "SWTBlackPaintable"
import "NullPaintable"
import "Paintable"
import "BasicArrayListD"
import "BasicArrayList"
import "Rectangle"
import "ViewPositionBase"
import "GL"
import "AllBinaryLayerManager"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "GameLayerUtil"
import "ViewPositionEvent"
import "Graphics"

public class AllBinaryGameLayer : AllBinaryLayer
{
public:
   CommonStrings commonStrings;
   BasicColorSetUtil basicSetColorUtil;
   BasicColor RED;
   Paintable paintable;
   BasicArrayList gameKeyEventList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ViewPositionEventListenerInterface") || !strcmp(jname, "OpenGLSurfaceChangedInterface") || !strcmp(jname, "EventListenerInterface") || AllBinaryLayer::jimplements(jname);
   }

   void jfields_AllBinaryGameLayer()
   {
      BasicColorFactory jtemp1;
    this.commonStrings = CommonStrings_getInstance();
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.RED = jtemp1.RED;
    this.paintable = AllBinaryGameLayer_createPaintable();
    this.gameKeyEventList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   AllBinaryGameLayer jinit_AllBinaryGameLayer_3(JString name, Rectangle layerInfo, ViewPositionBase viewPosition)
   {
      {
        jinit_AllBinaryLayer_3(name, layerInfo, viewPosition);
        jfields_AllBinaryGameLayer();
      }
      return this;
   }
   virtual void set_(JObject gl)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void move()
   {
   }
   virtual BasicArrayList getGameKeyEventList()
   {
        return this.gameKeyEventList;
   }
   virtual void processInput(AllBinaryLayerManager allBinaryLayerManager)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp2;
        jtemp2 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp2.PERFORMANCE_MESSAGE, this);
   }
   virtual void onViewPositionChangeEvent()
   {
        this.onChangeEvent(this.viewPositionEvent);
   }
   virtual void onChangeEvent(ViewPositionEvent layerManagerEvent)
   {
        if (GameLayerUtil_isOnScreen(this)) {
            this.setVisible(true);
        } else {
            this.setVisible(false);
        }
   }
   virtual void paintFirst(Graphics graphics)
   {
        this.paintable.paint(graphics);
   }
   virtual void paintDebug(Graphics graphics)
   {
        ViewPositionBase viewPosition;
        int viewX;
        int viewY;
        viewPosition = this.getViewPosition();
        viewX = viewPosition.getX();
        viewY = viewPosition.getY();
        this.basicSetColorUtil.setBasicColorP(graphics, this.RED);
        graphics.drawRect_4_intintintint(viewX, viewY, this.getWidth(), this.getHeight());
   }
   virtual void setWidth(int width)
   {
        AllBinaryLayer::setLayerWidth(width);
        this.setHalfWidth(width >> 1);
   }
   virtual void setHeight(int height)
   {
        AllBinaryLayer::setLayerHeight(height);
        this.setHalfHeight(height >> 1);
   }
};


void AllBinaryGameLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Paintable AllBinaryGameLayer_createPaintable()
{
        if ((SWTUtil_jclinit(), SWTUtil_isSWT)) {
            return (SWTBlackPaintable { }).jinit_SWTBlackPaintable_0();
        }
        return NullPaintable_getInstance();
}


