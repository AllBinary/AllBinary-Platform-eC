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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GroupCommonFactory"
import "StdUtil"
import "ABHashtable"
import "CollidableDestroyableDamageableLayer"
import "Group"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "ABCustomItem"
import "DirectionFactory"
import "AllBinaryGameLayerManager"
import "ScrollSelectionForm"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "GPoint"
import "StringMaker"
import "StringUtil"
import "LayerInterfaceFactoryImageItem"
import "LayerInterfaceFactoryInterface"
import "RTSLayer"

public class RTSFormInput : JObject
{
public:
   LogUtil logUtil;
   GroupCommonFactory groupCommonFactory;
   ABHashtable hashtable;
   CollidableDestroyableDamageableLayer * newUnconstructedRTSLayerInterfaceArray;
   Group * groupInterfaceArray;
   GeographicMapCellPosition selectedGeographicCellPosition;
   bool stickyItemSelected;
   int selectedStickyItemIndex;
   ABCustomItem selectedStickyItem;

   void jfields_RTSFormInput()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.groupCommonFactory = GroupCommonFactory_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
    this.newUnconstructedRTSLayerInterfaceArray = ((CollidableDestroyableDamageableLayer *) JR_newArray(sizeof(CollidableDestroyableDamageableLayer), 7));
    this.selectedGeographicCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.selectedStickyItem = ABCustomItem_getNullInstance();
   }
   RTSFormInput jinit_RTSFormInput_1(Group * groupInterfaceArray)
   {
      DirectionFactory jtemp2;
      DirectionFactory jtemp3;
      jinit_JObject_0();
      jfields_RTSFormInput();
      {
        int size;
        size = JR_len(this.newUnconstructedRTSLayerInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), index)] = CollidableDestroyableDamageableLayer_getNullInstance();
        } }
        this.groupInterfaceArray = groupInterfaceArray;
        jtemp2 = DirectionFactory_getInstance();
        jtemp3 = DirectionFactory_getInstance();
        this.hashtable.put(jtemp2.NAME, jtemp3.DOWN);
        if (groupInterfaceArray != null) {
            this.hashtable.put(this.groupCommonFactory.ID, (void *)(groupInterfaceArray));
        }
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
   }
   virtual void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
        int index;
        ScrollSelectionForm scrollSelectionForm;
        ABCustomItem item;
        index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return;
        }
        scrollSelectionForm = ((ScrollSelectionForm)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(rtsPlayerLayerInterface));
        item = scrollSelectionForm.get_(index);
        if (item == null) {
            return;
        }
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
   }
   virtual void process(AllBinaryLayerManager layerManager)
   {
        this.setAllBinaryGameLayerManager(((AllBinaryGameLayerManager)(layerManager)));
   }
   virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
   }
   virtual bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
        int index;
        ScrollSelectionForm scrollSelectionForm;
        ABCustomItem item;
        index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return false;
        }
        scrollSelectionForm = ((ScrollSelectionForm)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(rtsPlayerLayerInterface));
        item = scrollSelectionForm.get_(index);
        if (item == null) {
            return false;
        }
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        return true;
   }
   virtual void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
   }
   virtual ABCustomItem getItemAt(JObject rtsPlayerLayerInterface, GPoint point)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringUtil jtemp7;
        ScrollSelectionForm scrollSelectionForm;
        jtemp7 = StringUtil_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(JR_lit("Point: "));
        jtemp4 = jtemp5.append(jtemp7.toString1(point));
        this.logUtil.putF(jtemp4.toString(), this, JR_lit("getItemAt"));
        scrollSelectionForm = ((ScrollSelectionForm)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(rtsPlayerLayerInterface));
        return scrollSelectionForm.getSelectedItem(point);
   }
   virtual int getIndexAt(JObject rtsPlayerLayerInterface, GPoint point)
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringUtil jtemp11;
        ScrollSelectionForm scrollSelectionForm;
        jtemp11 = StringUtil_getInstance();
        jtemp10 = (StringMaker { }).jinit_StringMaker_0();
        jtemp9 = jtemp10.append(JR_lit("Point: "));
        jtemp8 = jtemp9.append(jtemp11.toString1(point));
        this.logUtil.putF(jtemp8.toString(), this, JR_lit("getItemAt"));
        scrollSelectionForm = ((ScrollSelectionForm)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCurrentScrollSelectionForm"))(rtsPlayerLayerInterface));
        return scrollSelectionForm.getSelectedIndexForPoint(point);
   }
   virtual CollidableDestroyableDamageableLayer getInstance3(AllBinaryLayerManager layerManager, ABCustomItem aItem, GeographicMapCellPosition geographicMapCellPosition)
   {
        LayerInterfaceFactoryImageItem item;
        JObject layerInterfaceFactoryInterface;
        GPoint cellPoint;
        item = ((LayerInterfaceFactoryImageItem)(aItem));
        layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface();
        cellPoint = geographicMapCellPosition.getPoint();
        if (layerInterfaceFactoryInterface != null) {
            this.hashtable.put((AllBinaryGameLayerManager_jclinit(), AllBinaryGameLayerManager_ID), layerManager);
            return ((RTSLayer)(((AllBinaryLayer)((void * (*)(void *, void *, int, int, int))JR_method(layerInterfaceFactoryInterface, "getNextInstance"))(layerInterfaceFactoryInterface, this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ()))));
        }
        return CollidableDestroyableDamageableLayer_getNullInstance();
   }
   virtual GeographicMapCellPosition getSelectedGeographicCellPosition()
   {
        return this.selectedGeographicCellPosition;
   }
   virtual void setSelectedGeographicCellPosition(GeographicMapCellPosition selectedGeographicCellPosition)
   {
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
        jtemp14 = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = jtemp14.append(JR_lit("Selected GeographicMapCellPosition: "));
        jtemp12 = jtemp13.append(selectedGeographicCellPosition.toString());
        this.logUtil.putF(jtemp12.toString(), this, JR_lit("setSelectedGeographicCellPosition"));
        this.selectedGeographicCellPosition = selectedGeographicCellPosition;
   }
   virtual bool isStickyItemSelected()
   {
        return this.stickyItemSelected;
   }
   virtual void setStickyItemSelected(bool stickyItemSelected)
   {
        this.stickyItemSelected = stickyItemSelected;
   }
   virtual ABCustomItem getSelectedStickyItem()
   {
        return this.selectedStickyItem;
   }
   virtual void setSelectedStickyItem(ABCustomItem selectedStickyItem)
   {
        this.selectedStickyItem = selectedStickyItem;
   }
   virtual int getSelectedStickyItemIndex()
   {
        return this.selectedStickyItemIndex;
   }
   virtual void setSelectedStickyItemIndex(int selectedStickyItemIndex)
   {
        this.selectedStickyItemIndex = selectedStickyItemIndex;
   }
   virtual ABHashtable getHashtable()
   {
        return this.hashtable;
   }
};


void RTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


