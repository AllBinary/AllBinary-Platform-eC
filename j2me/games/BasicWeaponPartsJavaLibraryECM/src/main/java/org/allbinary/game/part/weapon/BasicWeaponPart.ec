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
// package org.allbinary.game.part.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PartInterface"
import "SalvoInterface"
import "AllBinaryLayer"
import "WeaponProperties"
import "NoScoreable"
import "RelativeRelationship"
import "Animation"
import "NullAnimationFactory"
import "ScoreableInterface"
import "AllBinaryLayerManager"
import "CommonStrings"
import "ViewPositionBase"
import "Graphics"

public class BasicWeaponPart : JObject
{
public:
   Animation animationInterface;
   AllBinaryLayer ownerLayerInterface;
   WeaponProperties weaponProperties;
   JObject scoreableInterface;
   RelativeRelationship relativeRelationship;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PartInterface") || !strcmp(jname, "SalvoInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "AnimationInterfaceCompositeInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicWeaponPart()
   {
      NullAnimationFactory jtemp2;
    jtemp2 = NullAnimationFactory_getFactoryInstance();
    this.animationInterface = jtemp2.getInstance1(0);
    this.ownerLayerInterface = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
    this.weaponProperties = (WeaponProperties_jclinit(), WeaponProperties_NULL_WEAPON_PROPERTIES);
    this.scoreableInterface = NoScoreable_getInstance();
    this.relativeRelationship = (RelativeRelationship_jclinit(), RelativeRelationship_NULL_RELATIVE_RELATIONSHIP);
   }
   BasicWeaponPart jinit_BasicWeaponPart_5(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, JObject scoreableInterface, RelativeRelationship relativeRelationship)
   {
      jinit_JObject_0();
      jfields_BasicWeaponPart();
      {
        this.init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.setAnimationInterface(animationInterface);
      }
      return this;
   }
   virtual void init(AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, JObject scoreableInterface, RelativeRelationship relativeRelationship)
   {
        this.setOwnerLayerInterface(sourceLayerInterface);
        this.setWeaponProperties(weaponProperties);
        this.scoreableInterface = scoreableInterface;
        this.relativeRelationship = relativeRelationship;
   }
   virtual void process(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle)
   {
        this.processScore(allbinaryLayerManager, angle, otherAngle, this.getWeaponProperties(), this.scoreableInterface);
   }
   virtual void processScore(AllBinaryLayerManager allbinaryLayerManager, short angle, short otherAngle, WeaponProperties weaponProperties, JObject scoreableInterface)
   {
      CommonStrings jtemp3;
        jtemp3 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp3.NOT_IMPLEMENTED));
   }
   virtual AllBinaryLayer getOwnerLayerInterface()
   {
        return this.ownerLayerInterface;
   }
   virtual void setOwnerLayerInterface(AllBinaryLayer ownerLayerInterface)
   {
        this.ownerLayerInterface = ownerLayerInterface;
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
   virtual void setAnimationInterface(Animation animationInterface)
   {
        this.animationInterface = animationInterface;
   }
   virtual void paint(Graphics graphics)
   {
      AllBinaryLayer jtemp4;
        ViewPositionBase viewPosition;
        int viewX;
        int viewY;
        jtemp4 = this.getOwnerLayerInterface();
        viewPosition = jtemp4.getViewPosition();
        viewX = viewPosition.getX();
        viewY = viewPosition.getY();
        this.animationInterface.paintXY(graphics, viewX, viewY);
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual WeaponProperties getWeaponProperties()
   {
        return this.weaponProperties;
   }
   virtual void setWeaponProperties(WeaponProperties weaponProperties)
   {
        this.weaponProperties = weaponProperties;
   }
};

BasicWeaponPart BasicWeaponPart_NULL_BASIC_WEAPON_PART;

void BasicWeaponPart_jclinit()
{
   static bool jdone = false;
      NullAnimationFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullAnimationFactory_getFactoryInstance();
    
   BasicWeaponPart_NULL_BASIC_WEAPON_PART = BasicWeaponPart_createBasicWeaponPart(jtemp1.getInstance1(0));
}

BasicWeaponPart BasicWeaponPart_createBasicWeaponPart(Animation animationInterface)
{
        return (BasicWeaponPart { }).jinit_BasicWeaponPart_5(animationInterface, (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER), (WeaponProperties_jclinit(), WeaponProperties_NULL_WEAPON_PROPERTIES), NoScoreable_getInstance(), (RelativeRelationship_jclinit(), RelativeRelationship_NULL_RELATIVE_RELATIONSHIP));
}


