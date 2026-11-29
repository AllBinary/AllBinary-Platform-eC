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
import "LogUtil"
import "GroupCommonFactory"
import "WeaponProperties"
import "PartInterface"
import "BasicWeaponPart"
import "RTSLayer"
import "StringMaker"
import "BasicArrayList"
import "StdUtil"
import "ABHashtable"
import "FakeLayerManager"
import "GameInfo"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "DirectionFactory"
import "BasicGroupFactory"
import "BaseRaceTrackGeographicMap"

public class RTSLayerUtil : JObject
{
public:
   LogUtil logUtil;
   GroupCommonFactory groupCommonFactory;
   int64 MAX_RELOAD_TIME;

   void jfields_RTSLayerUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.groupCommonFactory = GroupCommonFactory_getInstance();
    this.MAX_RELOAD_TIME = ((int64) (Integer_jclinit(), Integer_MAX_VALUE)) / 100000LL;
   }

   RTSLayerUtil jinit_RTSLayerUtil_0()
   {
      jinit_JObject_0();
      jfields_RTSLayerUtil();
      return this;
   }
   WeaponProperties createWeaponProperties(WeaponProperties weaponProperties, int currentLevel, int lastLevel)
   {
        int64 reloadTime;
        WeaponProperties newWeaponProperties;
        reloadTime = weaponProperties.getReloadTime();
        if (lastLevel > currentLevel) {
            reloadTime = reloadTime + 50LL;
        } else if (lastLevel < currentLevel) {
            reloadTime = reloadTime - 50LL;
        }
        
        newWeaponProperties = (WeaponProperties { }).jinit_WeaponProperties_5(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), weaponProperties.getDamage() / lastLevel * currentLevel, weaponProperties.getDissipation());
        return newWeaponProperties;
   }
   virtual void downgrade(RTSLayer rtsLayer)
   {
      int jtemp2;
        JObject * partInterfaceArray;
        int size;
        BasicWeaponPart partInterface;
        rtsLayer.setLevel(rtsLayer.getLevel() - 1);
        partInterfaceArray = rtsLayer.getPartInterfaceArray();
        size = JR_len(partInterfaceArray);
        partInterface = null;
        index--; jtemp2 = index;
        { int index; for (index = size; jtemp2 >= 0; ) {
            partInterface = ((BasicWeaponPart)(partInterfaceArray[index]));
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() + 1));
        } }
        rtsLayer.select();
   }
   virtual void upgrade(RTSLayer rtsLayer)
   {
      int jtemp3;
        JObject * partInterfaceArray;
        int size;
        BasicWeaponPart partInterface;
        rtsLayer.setLevel(rtsLayer.getLevel() + 1);
        partInterfaceArray = rtsLayer.getPartInterfaceArray();
        size = JR_len(partInterfaceArray);
        partInterface = null;
        index--; jtemp3 = index;
        { int index; for (index = size; jtemp3 >= 0; ) {
            partInterface = ((BasicWeaponPart)(partInterfaceArray[index]));
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() - 1));
        } }
        rtsLayer.select();
   }
   virtual int64 getCostExponential(int64 cost)
   {
        return ((cost * cost * cost) / (cost * 1000LL));
   }
   int getWeaponPropertiesCost(WeaponProperties weaponProperties)
   {
        int64 cost;
        cost = (((int64) (weaponProperties.getDamage() + weaponProperties.getRange())) + ((this.MAX_RELOAD_TIME / weaponProperties.getReloadTime()) >> 1));
        cost = this.getCostExponential(cost);
        return ((int) cost);
   }
   virtual int getCost(RTSLayer rtsLayer)
   {
        int total;
        JObject * partInterfaceArray;
        int size;
        BasicWeaponPart partInterface;
        WeaponProperties weaponProperties;
        total = 0;
        partInterfaceArray = rtsLayer.getPartInterfaceArray();
        size = JR_len(partInterfaceArray);
        partInterface = null;
        weaponProperties = null;
        { int index; for (index = size - 1; index >= 0; index--) {
            partInterface = ((BasicWeaponPart)(partInterfaceArray[index]));
            weaponProperties = partInterface.getWeaponProperties();
            total += this.getWeaponPropertiesCost(weaponProperties);
        } }
        return total;
   }
   virtual int getDowngradeCost(RTSLayer rtsLayer)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        JObject * partInterfaceArray;
        int size;
        int downgradeCost;
        BasicWeaponPart partInterface;
        WeaponProperties weaponProperties;
        int downgradeWeaponCost;
        int currentWeaponCost;
        partInterfaceArray = rtsLayer.getPartInterfaceArray();
        size = JR_len(partInterfaceArray);
        downgradeCost = 0;
        partInterface = null;
        weaponProperties = null;
        downgradeWeaponCost = 0;
        currentWeaponCost = 0;
        { int index; for (index = size - 1; index >= 0; index--) {
            partInterface = ((BasicWeaponPart)(partInterfaceArray[index]));
            weaponProperties = partInterface.getWeaponProperties();
            downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() - 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            downgradeCost += (currentWeaponCost - downgradeWeaponCost);
        } }
        downgradeCost = downgradeCost * 9 / 10;
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(JR_lit("Total Cost: "));
        jtemp4 = jtemp5.appendint(downgradeCost);
        this.logUtil.putF(jtemp4.toString(), this, JR_lit("getDowngradeCost"));
        return downgradeCost;
   }
   virtual int getUpgradeCost(RTSLayer rtsLayer)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        int upgradeCost;
        JObject * partInterfaceArray;
        int size;
        BasicWeaponPart partInterface;
        WeaponProperties weaponProperties;
        int upgradedWeaponCost;
        int currentWeaponCost;
        upgradeCost = 0;
        partInterfaceArray = rtsLayer.getPartInterfaceArray();
        size = JR_len(partInterfaceArray);
        partInterface = null;
        weaponProperties = null;
        upgradedWeaponCost = 0;
        currentWeaponCost = 0;
        { int index; for (index = size - 1; index >= 0; index--) {
            partInterface = ((BasicWeaponPart)(partInterfaceArray[index]));
            weaponProperties = partInterface.getWeaponProperties();
            upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() + 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            upgradeCost += (upgradedWeaponCost - currentWeaponCost);
        } }
        jtemp9 = (StringMaker { }).jinit_StringMaker_0();
        jtemp8 = jtemp9.append(JR_lit("Total Cost: "));
        jtemp7 = jtemp8.appendint(upgradeCost);
        this.logUtil.putF(jtemp7.toString(), this, JR_lit("getUpgradeCost"));
        return upgradeCost;
   }
   virtual void destroyAndClear(BasicArrayList list)
   {
        RTSLayer rtsLayer;
        rtsLayer = null;
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            rtsLayer = ((RTSLayer)(list.get_(index)));
            rtsLayer.setDestroyed(true);
        } }
        list.clear();
   }
   virtual ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap)
   {
      StdUtil jtemp10;
      DirectionFactory jtemp11;
      DirectionFactory jtemp12;
      BasicGroupFactory jtemp13;
        ABHashtable hashtable;
        FakeLayerManager layerManager;
        jtemp10 = StdUtil_getInstance();
        hashtable = jtemp10.createHashtable();
        layerManager = (FakeLayerManager { }).jinit_FakeLayerManager_1((GameInfo_jclinit(), GameInfo_NONE));
        layerManager.setGeographicMapInterface(((BasicGeographicMap *) JR_arrayOfRef(1, baseRaceTrackGeographicMap)));
        hashtable.put_2_ObjectObject((AllBinaryGameLayerManager_jclinit(), AllBinaryGameLayerManager_ID), layerManager);
        jtemp11 = DirectionFactory_getInstance();
        jtemp12 = DirectionFactory_getInstance();
        hashtable.put_2_ObjectObject(jtemp11.NAME, jtemp12.LEFT);
        jtemp13 = BasicGroupFactory_getInstance();
        hashtable.put_2_ObjectObject(this.groupCommonFactory.ID, jtemp13.NONE_ARRAY);
        return hashtable;
   }
};

RTSLayerUtil RTSLayerUtil_instance;

void RTSLayerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSLayerUtil_instance = (RTSLayerUtil { }).jinit_RTSLayerUtil_0();
}

RTSLayerUtil RTSLayerUtil_getInstance()
{
        return (RTSLayerUtil_jclinit(), RTSLayerUtil_instance);
}


