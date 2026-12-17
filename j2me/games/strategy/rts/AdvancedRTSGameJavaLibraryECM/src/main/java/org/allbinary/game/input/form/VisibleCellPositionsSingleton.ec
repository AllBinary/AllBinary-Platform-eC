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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BuildingEventListenerInterface"
import "ScrollMapEventListenerInterface"
import "NullUtil"
import "SimpleTiledLayer"
import "LocalPlayerBuildingEventHandler"
import "ScrollMapEventHandler"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "RTSLayerEvent"
import "ScrollMapEvent"
import "CellPosition"
import "BasicArrayList"
import "Graphics"

public class VisibleCellPositionsSingleton : JObject
{
public:
   short * * stationaryVisibleCellPositions;
   short * * visibleCellPositions;
   short * * currentlyVisibleCellPositions;
   SimpleTiledLayer ALL_VISIBLE_TILEDLAYER;
   SimpleTiledLayer simpleTiledLayer;
   SimpleTiledLayer paintSimpleTiledLayer;
   int currentIndex;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BuildingEventListenerInterface") || !strcmp(jname, "ScrollMapEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_VisibleCellPositionsSingleton()
   {
      NullUtil jtemp1;
      NullUtil jtemp2;
      NullUtil jtemp3;
    jtemp1 = NullUtil_getInstance();
    this.stationaryVisibleCellPositions = jtemp1.NULL_SHORT_ARRAY_ARRAY;
    jtemp2 = NullUtil_getInstance();
    this.visibleCellPositions = jtemp2.NULL_SHORT_ARRAY_ARRAY;
    jtemp3 = NullUtil_getInstance();
    this.currentlyVisibleCellPositions = jtemp3.NULL_SHORT_ARRAY_ARRAY;
    this.ALL_VISIBLE_TILEDLAYER = (SimpleTiledLayer { }).jinit_SimpleTiledLayer_4(0, 0, 0, 0);
    this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
    this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
   }
   VisibleCellPositionsSingleton jinit_VisibleCellPositionsSingleton_0()
   {
      LocalPlayerBuildingEventHandler jtemp4;
      ScrollMapEventHandler jtemp5;
      jinit_JObject_0();
      jfields_VisibleCellPositionsSingleton();
      {
        jtemp4 = LocalPlayerBuildingEventHandler_getInstance();
        jtemp4.addListenerInterface(this);
        jtemp5 = ScrollMapEventHandler_getInstance();
        jtemp5.addListenerInterface(this);
      }
      return this;
   }
   virtual void init(SimpleTiledLayer simpleTiledLayer)
   {
        int rows;
        int columns;
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        this.currentIndex = 0;
        rows = simpleTiledLayer.getRows();
        columns = simpleTiledLayer.getColumns();
        this.stationaryVisibleCellPositions = ((short * *) JR_newArray2(sizeof(short), 2, rows, columns));
        this.visibleCellPositions = ((short * *) JR_newArray2(sizeof(short), 2, rows, columns));
        this.currentlyVisibleCellPositions = ((short * *) JR_newArray2(sizeof(short), 2, rows, columns));
        this.setSimpleTiledLayer(simpleTiledLayer);
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp6;
        jtemp6 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp6.PERFORMANCE_MESSAGE, this);
   }
   virtual void onBuildingEvent(RTSLayerEvent event)
   {
        this.paintSimpleTiledLayer = this.simpleTiledLayer;
   }
   virtual void onMoveEvent(ScrollMapEvent scrollMapEvent)
   {
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy());
   }
   virtual void addStationaryCellPositions(BasicArrayList list)
   {
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            CellPosition cellPosition;
            cellPosition = ((CellPosition)(list.get_(index)));
            this.stationaryVisibleCellPositions[JR_index((void *)(this.stationaryVisibleCellPositions), cellPosition.getRow())][cellPosition.getColumn()]++;
        } }
   }
   virtual void removeStationaryCellPositions(BasicArrayList list)
   {
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            CellPosition cellPosition;
            cellPosition = ((CellPosition)(list.get_(index)));
            this.stationaryVisibleCellPositions[JR_index((void *)(this.stationaryVisibleCellPositions), cellPosition.getRow())][cellPosition.getColumn()]--;
        } }
   }
   virtual void update()
   {
        if (this.currentIndex == 0) {
            short * * temp;
            temp = this.currentlyVisibleCellPositions;
            this.currentlyVisibleCellPositions = this.visibleCellPositions;
            this.visibleCellPositions = temp;
            { int index; for (index = JR_len(this.visibleCellPositions) - 1; index >= 0; index--) {
                { int index2; for (index2 = JR_len(this.visibleCellPositions[JR_index((void *)(this.visibleCellPositions), 0)]) - 1; index2 >= 0; index2--) {
                    this.visibleCellPositions[JR_index((void *)(this.visibleCellPositions), index)][index2] = this.stationaryVisibleCellPositions[JR_index((void *)(this.stationaryVisibleCellPositions), index)][index2];
                } }
            } }
        }
        this.currentIndex++;
        if (this.currentIndex > 10) {
            this.currentIndex = 0;
        }
   }
   virtual bool shouldProcess()
   {
        if (this.currentIndex == 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual void addCellPositions(BasicArrayList list)
   {
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            CellPosition cellPosition;
            cellPosition = ((CellPosition)(list.get_(index)));
            this.visibleCellPositions[JR_index((void *)(this.visibleCellPositions), cellPosition.getRow())][cellPosition.getColumn()]++;
        } }
   }
   virtual bool isVisible(CellPosition cellPosition)
   {
        if (this.visibleCellPositions[JR_index((void *)(this.visibleCellPositions), cellPosition.getRow())][cellPosition.getColumn()] > 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual void move(int dx, int dy)
   {
      SimpleTiledLayer jtemp7;
        jtemp7 = this.getSimpleTiledLayer();
        jtemp7.moveDXY(dx, dy);
   }
   virtual void paint(Graphics graphics)
   {
        this.paintSimpleTiledLayer.paint_2(graphics, (void *)(this.currentlyVisibleCellPositions));
   }
   void setSimpleTiledLayer(SimpleTiledLayer simpleTiledLayer)
   {
        this.simpleTiledLayer = simpleTiledLayer;
   }
   virtual SimpleTiledLayer getSimpleTiledLayer()
   {
        return this.simpleTiledLayer;
   }
};

VisibleCellPositionsSingleton VisibleCellPositionsSingleton_instance;

void VisibleCellPositionsSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VisibleCellPositionsSingleton_instance = (VisibleCellPositionsSingleton { }).jinit_VisibleCellPositionsSingleton_0();
}

VisibleCellPositionsSingleton VisibleCellPositionsSingleton_getInstance()
{
        return (VisibleCellPositionsSingleton_jclinit(), VisibleCellPositionsSingleton_instance);
}


