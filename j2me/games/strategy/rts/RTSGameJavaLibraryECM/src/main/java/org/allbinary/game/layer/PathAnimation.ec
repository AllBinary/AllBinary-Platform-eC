/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import "Animation"
import "LogUtil"
import "LinePathAnimation"
import "PathFindingLayerInterface"
import "AllBinaryGameLayerManager"
import "BasicColorFactory"
import "BasicColor"
import "WaypointBehaviorBase"
import "GeographicMapCellHistory"
import "BasicArrayList"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryTiledLayer"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "GPoint"
import "CanvasStrings"
import "Graphics"

public class PathAnimation : Animation
{
public:
   LogUtil logUtil;
   LinePathAnimation linePathAnimation;
   JObject pathFindingLayer;
   AllBinaryGameLayerManager allBinaryGameLayerManagerP;
   BasicColor startColor;
   BasicColor middleColor;
   BasicColor endColor;

   void jfields_PathAnimation()
   {
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
      BasicColorFactory jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager_getNullInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.startColor = jtemp1.RED;
    jtemp2 = BasicColorFactory_getInstance();
    this.middleColor = jtemp2.BLUE;
    jtemp3 = BasicColorFactory_getInstance();
    this.endColor = jtemp3.GREEN;
   }
   PathAnimation jinit_PathAnimation_2(JObject pathFindingLayer, LinePathAnimation linePathAnimation)
   {
      jinit_Animation_0();
      jfields_PathAnimation();
      {
        this.pathFindingLayer = pathFindingLayer;
        this.linePathAnimation = linePathAnimation;
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
   }
   virtual void nextFrame()
   {
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      CanvasStrings jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            WaypointBehaviorBase waypointBehaviorBase;
            waypointBehaviorBase = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(this.pathFindingLayer, "getWaypointBehavior"))(this.pathFindingLayer));
            if (waypointBehaviorBase != null) {
                GeographicMapCellHistory geographicMapCellHistory;
                BasicArrayList list;
                int size;
                geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory();
                list = geographicMapCellHistory.getTracked();
                size = list.size();
                if (size > 0) {
                    JObject geographicMapCompositeInterface;
                    BasicGeographicMap geographicMapInterface;
                    AllBinaryTiledLayer tiledLayer;
                    GeographicMapCellPosition geographicMapCellPosition;
                    GPoint nextPoint;
                    GPoint point;
                    int start;
                    geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
                    geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
                    tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    geographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                    nextPoint = null;
                    point = null;
                    start = size - 2;
                    { int index; for (index = 0; index < size - 1; index++) {
                        if (index == start) {
                            this.setBasicColorP(this.startColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else if (geographicMapCellHistory.isVisited(geographicMapCellPosition)) {
                            this.setBasicColorP(this.endColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else {
                            this.setBasicColorP(this.middleColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        geographicMapCellPosition = ((GeographicMapCellPosition)(list.get_(index)));
                        point = geographicMapCellPosition.getMidPoint();
                        geographicMapCellPosition = ((GeographicMapCellPosition)(list.get_(index + 1)));
                        nextPoint = geographicMapCellPosition.getMidPoint();
                        this.linePathAnimation.paint(graphics, point, nextPoint, tiledLayer);
                    } }
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = CanvasStrings_getInstance();
            this.logUtil.putF(JR_lit("Cleared Target"), this, jtemp4.PAINT);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void PathAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


