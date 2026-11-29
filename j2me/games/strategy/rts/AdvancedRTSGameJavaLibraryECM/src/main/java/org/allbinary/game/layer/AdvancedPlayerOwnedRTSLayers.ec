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
import "PlayerOwnedRTSLayers"
import "BasicArrayListD"
import "BasicArrayList"
import "RTSLayer"
import "AllBinaryGameLayer"
import "StringMaker"

public class AdvancedPlayerOwnedRTSLayers : PlayerOwnedRTSLayers
{
public:
   BasicArrayList unitsList;
   BasicArrayList waypointsList;
   BasicArrayList buildingList;
   BasicArrayList baseList;
   BasicArrayList garrisonList;
   BasicArrayList houseList;
   BasicArrayList labList;
   BasicArrayList factoryList;

   void jfields_AdvancedPlayerOwnedRTSLayers()
   {
    this.unitsList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.waypointsList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.buildingList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.baseList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.garrisonList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.houseList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.labList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.factoryList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   AdvancedPlayerOwnedRTSLayers jinit_AdvancedPlayerOwnedRTSLayers_0()
   {
      jinit_PlayerOwnedRTSLayers_0();
      jfields_AdvancedPlayerOwnedRTSLayers();
      return this;
   }
   virtual void addUnit(RTSLayer rtsLayer)
   {
        this.unitsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void addWaypoint(RTSLayer rtsLayer)
   {
        this.waypointsList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void addBase(RTSLayer rtsLayer)
   {
        this.baseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void addGarrison(RTSLayer rtsLayer)
   {
        this.garrisonList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void addHouse(RTSLayer rtsLayer)
   {
        this.houseList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void addLab(RTSLayer rtsLayer)
   {
        this.labList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void addFactory(RTSLayer rtsLayer)
   {
        this.factoryList.add(rtsLayer);
        this.buildingList.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
   }
   virtual void removeUnit(AllBinaryGameLayer gameLayer)
   {
        this.unitsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
   }
   virtual void removeWaypoint(AllBinaryGameLayer gameLayer)
   {
        this.waypointsList.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
   }
   virtual BasicArrayList getUnitsList()
   {
        return this.unitsList;
   }
   virtual BasicArrayList getWaypointsList()
   {
        return this.waypointsList;
   }
   virtual BasicArrayList getBaseList()
   {
        return this.baseList;
   }
   virtual BasicArrayList getGarrisonList()
   {
        return this.garrisonList;
   }
   virtual BasicArrayList getHouseList()
   {
        return this.houseList;
   }
   virtual BasicArrayList getLabList()
   {
        return this.labList;
   }
   virtual BasicArrayList getFactoryList()
   {
        return this.factoryList;
   }
   virtual int getTotalBuildings()
   {
        return this.baseList.size() + this.garrisonList.size() + this.houseList.size() + this.labList.size() + this.factoryList.size();
   }
   virtual void removeBuilding(AllBinaryGameLayer layerInterface)
   {
      BasicArrayList jtemp1;
      BasicArrayList jtemp2;
      BasicArrayList jtemp3;
      BasicArrayList jtemp4;
      BasicArrayList jtemp5;
        this.buildingList.add(layerInterface);
        jtemp1 = this.getBaseList();
        if (jtemp1.remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (jtemp2.remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (jtemp3.remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (jtemp4.remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (jtemp5.remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        }
   }
   virtual JString toString()
   {
      BasicArrayList jtemp6;
      BasicArrayList jtemp7;
      BasicArrayList jtemp8;
      BasicArrayList jtemp9;
      BasicArrayList jtemp10;
      BasicArrayList jtemp11;
      BasicArrayList jtemp12;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(PlayerOwnedRTSLayers::toString());
        stringBuffer.append(JR_lit(" Bases: "));
        jtemp6 = this.getBaseList();
        stringBuffer.appendint(jtemp6.size());
        stringBuffer.append(JR_lit(" Factory: "));
        jtemp7 = this.getFactoryList();
        stringBuffer.appendint(jtemp7.size());
        stringBuffer.append(JR_lit(" Garrison: "));
        jtemp8 = this.getGarrisonList();
        stringBuffer.appendint(jtemp8.size());
        stringBuffer.append(JR_lit(" Labs: "));
        jtemp9 = this.getLabList();
        stringBuffer.appendint(jtemp9.size());
        stringBuffer.append(JR_lit(" Houses: "));
        jtemp10 = this.getHouseList();
        stringBuffer.appendint(jtemp10.size());
        stringBuffer.append(JR_lit(" Waypoints: "));
        jtemp11 = this.getWaypointsList();
        stringBuffer.appendint(jtemp11.size());
        stringBuffer.append(JR_lit(" Units: "));
        jtemp12 = this.getUnitsList();
        stringBuffer.appendint(jtemp12.size());
        return stringBuffer.toString();
   }
   virtual BasicArrayList getBuildingList()
   {
        return this.buildingList;
   }
};


void AdvancedPlayerOwnedRTSLayers_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


