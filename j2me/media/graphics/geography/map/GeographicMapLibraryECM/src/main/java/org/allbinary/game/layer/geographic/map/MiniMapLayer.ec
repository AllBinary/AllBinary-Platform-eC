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
// package org.allbinary.game.layer.geographic.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "GeographicMapCellPositionEventListenerInterface"
import "AllBinaryTiledLayer"
import "BasicGeographicMapCellPositionFactory"
import "BasicArrayList"
import "CircleFilledAnimation"
import "StringUtil"
import "Rectangle"
import "PointFactory"
import "BasicColorFactory"
import "BasicArrayListD"
import "GeographicMapCellPositionEventHandler"
import "BasicGeographicMap"
import "ViewPositionBase"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "ColorCompositeInterface"
import "GeographicMapCellPositionEvent"
import "GeographicMapCellPosition"
import "GPoint"
import "BasicColor"
import "Graphics"

public class MiniMapLayer : AllBinaryLayer
{
public:
   AllBinaryTiledLayer allBinaryTiledLayer;
   BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
   BasicArrayList list;
   BasicArrayList basicColorList;
   BasicArrayList positionList;
   CircleFilledAnimation animationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCellPositionEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || AllBinaryLayer::jimplements(jname);
   }
   MiniMapLayer jinit_MiniMapLayer_2(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition)
   {
      StringUtil jtemp1;
      PointFactory jtemp2;
      AllBinaryTiledLayer jtemp3;
      AllBinaryTiledLayer jtemp4;
      BasicColorFactory jtemp5;
      GeographicMapCellPositionEventHandler jtemp6;
      {
        jtemp2 = PointFactory_getInstance();
        jtemp3 = geographicMapInterface.getAllBinaryTiledLayer();
        jtemp4 = geographicMapInterface.getAllBinaryTiledLayer();
        jtemp1 = StringUtil_getInstance();
        jinit_AllBinaryLayer_3(jtemp1.EMPTY_STRING, (Rectangle { }).jinit_Rectangle_3(jtemp2.createXY(0, viewPosition.getY()), jtemp3.getWidth(), jtemp4.getHeight()), viewPosition);
        this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        jtemp5 = BasicColorFactory_getInstance();
        this.animationInterface = (CircleFilledAnimation { }).jinit_CircleFilledAnimation_3(this.allBinaryTiledLayer.getCellWidth(), this.allBinaryTiledLayer.getCellHeight(), jtemp5.WHITE);
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.basicColorList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.positionList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp6 = GeographicMapCellPositionEventHandler_getInstance();
        jtemp6.addListener(this);
        this.init();
      }
      return this;
   }
   virtual void init()
   {
        this.allBinaryTiledLayer.setPosition(this.x, this.y, this.z);
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp7;
        jtemp7 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp7.PERFORMANCE_MESSAGE, this);
   }
   virtual void onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent geographicMapCellPositionEvent)
   {
        JObject colorCompositeInterface;
        int index;
        colorCompositeInterface = ((JObject)(geographicMapCellPositionEvent.getSource()));
        index = this.list.indexOf(colorCompositeInterface);
        if (index >= 0) {
            this.list.removeAt(index);
            this.basicColorList.removeAt(index);
            this.positionList.removeAt(index);
        }
   }
   virtual void onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent geographicMapCellPositionEvent)
   {
        JObject colorCompositeInterface;
        int layerIndex;
        int size;
        JObject nextColorCompositeInterface;
        GeographicMapCellPosition geographicMapCellPosition;
        GPoint point;
        colorCompositeInterface = ((JObject)(geographicMapCellPositionEvent.getSource()));
        layerIndex = -1;
        size = this.list.size();
        nextColorCompositeInterface = null;
        { int index; for (index = 0; index < size; index++) {
            nextColorCompositeInterface = ((JObject)(this.list.get_(index)));
            if (nextColorCompositeInterface == colorCompositeInterface) {
                layerIndex = index;
                break;
            }
        } }
        geographicMapCellPosition = this.geographicMapCellPositionFactory.getInstance1(geographicMapCellPositionEvent.getGeographicMapCellPosition());
        point = geographicMapCellPosition.getPoint();
        if (layerIndex == -1) {
            BasicColor basicColor;
            this.list.add(colorCompositeInterface);
            basicColor = ((BasicColor)((void * (*)(void *))JR_method(colorCompositeInterface, "getBasicColorP"))(colorCompositeInterface));
            this.basicColorList.add(basicColor);
            this.positionList.add(point);
            layerIndex = this.basicColorList.size() - 1;
        } else {
            this.positionList.set_(layerIndex, point);
        }
   }
   virtual void paintDots(Graphics graphics)
   {
        BasicArrayList localPositionList;
        BasicArrayList localBasicColorList;
        int length;
        GPoint point;
        BasicColor basicColor;
        localPositionList = this.positionList;
        localBasicColorList = this.basicColorList;
        length = localPositionList.size();
        point = null;
        basicColor = null;
        
        { int index; for (index = length; --index >= 0; ) {
            point = ((GPoint)(localPositionList.get_(index)));
            basicColor = ((BasicColor)(localBasicColorList.get_(index)));
            graphics.setColor_1_int(basicColor.intValue());
            this.animationInterface.setBasicColorP(basicColor);
            this.animationInterface.paintXY(graphics, point.getX() + this.x, point.getY() + this.y);
        } }
   }
   virtual void paint(Graphics graphics)
   {
        this.allBinaryTiledLayer.paint(graphics);
        this.paintDots(graphics);
   }
};


void MiniMapLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


