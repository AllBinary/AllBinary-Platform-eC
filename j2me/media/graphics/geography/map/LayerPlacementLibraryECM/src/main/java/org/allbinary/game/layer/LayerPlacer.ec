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
import "EnumerationUtil"
import "LayerInterfaceVisitor"
import "GPoint"
import "LayerPlacementInterface"
import "BasicArrayList"
import "LayerInterfaceFactory"
import "ABHashtable"
import "Enumeration"
import "AllBinaryLayer"
import "PointFactory"
import "LayerPlacementType"
import "LayerPlacementTypeFactory"

public class LayerPlacer : JObject
{
public:
   EnumerationUtil enumerationUtil;
   JObject layerInterfaceVisitor;
   GPoint dimension;

   void jfields_LayerPlacer()
   {
    this.enumerationUtil = EnumerationUtil_getInstance();
   }
   LayerPlacer jinit_LayerPlacer_2(JObject layerInterfaceVisitor, GPoint dimension)
   {
      jinit_JObject_0();
      jfields_LayerPlacer();
      {
        this.layerInterfaceVisitor = layerInterfaceVisitor;
        this.dimension = dimension;
      }
      return this;
   }
   virtual void processList(BasicArrayList list)
   {
        int size;
        JObject layerPlacementInterface;
        size = list.size();
        layerPlacementInterface = null;
        { int index; for (index = 0; index < size; index++) {
            layerPlacementInterface = ((JObject)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            this.process(layerPlacementInterface);
        } }
   }
   virtual void process(JObject layerPlacementInterface)
   {
        GPoint relativePoint;
        LayerInterfaceFactory layerInterfaceFactory;
        ABHashtable hashtable;
        JObject enumeration;
        GPoint point;
        ABHashtable layerHashtable;
        int x;
        int y;
        int z;
        AllBinaryLayer layerInterface;
        relativePoint = this.getPoint(layerPlacementInterface);
        layerInterfaceFactory = LayerInterfaceFactory_getInstance();
        hashtable = ((ABHashtable)((void * (*)(void *))JR_method(layerPlacementInterface, "getInstance"))(layerPlacementInterface));
        enumeration = hashtable.keys();
        point = null;
        layerHashtable = null;
        x = 0;
        y = 0;
        z = 0;
        layerInterface = null;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            point = ((GPoint)(this.enumerationUtil.nextElement(enumeration)));
            layerHashtable = ((ABHashtable)(hashtable.get_(point)));
            x = point.getX() + relativePoint.getX();
            y = point.getY() + relativePoint.getY();
            z = point.getZ() + relativePoint.getZ();
            layerInterface = layerInterfaceFactory.getNexInstance(layerHashtable, x, y, z);
            ((void (*)(void *, void *))JR_method(this.layerInterfaceVisitor, "visit"))(this.layerInterfaceVisitor, layerInterface);
        }
   }
   virtual GPoint getPoint(JObject layerPlacementInterface)
   {
      LayerPlacementTypeFactory jtemp1;
      LayerPlacementTypeFactory jtemp2;
        PointFactory pointFactory;
        LayerPlacementType layerPlacementType;
        pointFactory = PointFactory_getInstance();
        layerPlacementType = ((LayerPlacementType)((void * (*)(void *))JR_method(layerPlacementInterface, "getLayerType"))(layerPlacementInterface));
        jtemp1 = LayerPlacementTypeFactory_getInstance();
        if (layerPlacementType == jtemp1.MAP) {
            int width;
            int height;
            int x;
            int y;
            width = ((int (*)(void *))JR_method(layerPlacementInterface, "getWidth"))(layerPlacementInterface);
            height = ((int (*)(void *))JR_method(layerPlacementInterface, "getHeight"))(layerPlacementInterface);
            x = ((this.dimension.getX() - width) / 2);
            y = ((this.dimension.getY() - height) / 2);
            return pointFactory.createXY(x, y);
        } else if (layerPlacementType == jtemp2.UP) {
            int width;
            int height;
            int x;
            int y;
            width = ((int (*)(void *))JR_method(layerPlacementInterface, "getWidth"))(layerPlacementInterface);
            height = ((int (*)(void *))JR_method(layerPlacementInterface, "getHeight"))(layerPlacementInterface);
            x = ((this.dimension.getX() - width) / 2);
            y = -height;
            return pointFactory.createXY(x, y);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("PlacementType Not Recognized")));
        }
   }
};


void LayerPlacer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


