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
// package org.allbinary.game.layer.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MultiPlayerGameLayer"
import "TickableInterface"
import "NullAnimationFactory"
import "Animation"
import "AllBinaryLayer"
import "NoScoreable"
import "ScoreableInterface"
import "Movement"
import "WeaponProperties"
import "BasicGroupFactory"
import "RemoteInfo"
import "Rectangle"
import "ViewPositionBase"
import "CollidableWeaponBehavior"
import "CollidableBaseBehavior"
import "IndexedAnimation"
import "AllBinaryLayerManager"
import "GameConfigurationUtil"
import "DestroyedLayerProcessor"
import "Graphics"
import "GL"

public class WeaponLayer : MultiPlayerGameLayer
{
public:
   Animation animationInterface;
   Animation initAnimationInterface;
   Animation destroyedAnimationInterface;
   AllBinaryLayer sourceLayerInterface;
   int totalDamage;
   int initDamage;
   bool destroyed;
   JObject scoreableInterface;
   Movement movement;
   WeaponProperties weaponProperties;
   int multiPlayerType;
   CollidableWeaponBehavior collidableWeaponBehavior;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TickableInterface") || !strcmp(jname, "NamedInterface") || MultiPlayerGameLayer::jimplements(jname);
   }

   void jfields_WeaponLayer()
   {
      NullAnimationFactory jtemp1;
    jtemp1 = NullAnimationFactory_getFactoryInstance();
    this.animationInterface = jtemp1.getInstance1(0);
    this.sourceLayerInterface = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
    this.destroyed = true;
    this.scoreableInterface = NoScoreable_getInstance();
    this.weaponProperties = (WeaponProperties_jclinit(), WeaponProperties_NULL_WEAPON_PROPERTIES);
    this.collidableWeaponBehavior = CollidableWeaponBehavior_getNullInstance();
   }
   WeaponLayer jinit_WeaponLayer_8(JString name, RemoteInfo remoteInfo, int multiPlayerType, Movement movement, Animation animationInterface, Animation destroyedAnimationInterface, Rectangle rectangle, ViewPositionBase viewPosition)
   {
      BasicGroupFactory jtemp2;
      {
        jtemp2 = BasicGroupFactory_getInstance();
        jinit_MultiPlayerGameLayer_5(remoteInfo, (void *)(jtemp2.NONE_ARRAY), name, rectangle, viewPosition);
        jfields_WeaponLayer();
        this.initAnimationInterface = animationInterface;
        this.setAnimationInterface(animationInterface);
        this.destroyedAnimationInterface = destroyedAnimationInterface;
        this.movement = movement;
        this.multiPlayerType = multiPlayerType;
      }
      return this;
   }
   virtual void setCollidableInferface(CollidableBaseBehavior collidableInferface)
   {
        MultiPlayerGameLayer::setCollidableInferface(collidableInferface);
        this.collidableWeaponBehavior = ((CollidableWeaponBehavior)(this.getCollidableInferface()));
   }
   virtual void initXYZ(int x, int y, int z)
   {
        this.x = x;
        this.y = y;
        this.z = z;
   }
   virtual void init(AllBinaryLayer sourceLayerInterface, int angle, int otherAngle, WeaponProperties weaponProperties, JObject scoreable)
   {
        this.setWeaponPropertiesP(weaponProperties);
        this.setReadyForExplosion(false);
        this.setAnimationInterface(this.getInitAnimationInterfaceP());
        this.setOwnerLayerInterface(sourceLayerInterface);
        this.collidableWeaponBehavior.init(sourceLayerInterface);
        this.setGroupInterfaces();
        if (scoreable != null) {
            this.scoreableInterface = scoreable;
        }
        this.totalDamage = 0;
        this.initDamage = weaponProperties.getDamage();
        this.setDestroyed(false);
        this.movement.init(weaponProperties.getSpeed(), angle, otherAngle);
   }
   virtual void setGroupInterfaces()
   {
        BasicGroupFactory basicGroupFactory;
        basicGroupFactory = BasicGroupFactory_getInstance();
        if (this.sourceLayerInterface.getGroupInterface()[0] == basicGroupFactory.ENEMY) {
            this.setGroupInterface((void *)(basicGroupFactory.ENEMY_ARRAY));
        } else {
            this.setGroupInterface((void *)(this.sourceLayerInterface.getGroupInterface()));
        }
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
      Movement jtemp3;
        if (this.isExhausted() && !this.isDestroyed()) {
            if (this.isReadyForExplosion()) {
                IndexedAnimation indexedAnimationInterface;
                int currentFrame;
                indexedAnimationInterface = ((IndexedAnimation)(this.getAnimationInterface()));
                currentFrame = indexedAnimationInterface.getFrame();
                if (currentFrame < indexedAnimationInterface.getAnimationSize() - 1) {
                    indexedAnimationInterface.nextFrame();
                } else {
                    this.setDestroyed(true);
                }
            } else {
                CollidableWeaponBehavior collidableWeaponBehavior;
                collidableWeaponBehavior = ((CollidableWeaponBehavior)(this.getCollidableInferface()));
                if (collidableWeaponBehavior.isCollided()) {
                    this.setAnimationInterface(this.destroyedAnimationInterface);
                    jtemp3 = this.getMovement();
                    jtemp3.stop();
                    this.setReadyForExplosion(true);
                } else {
                    this.setDestroyed(true);
                }
            }
        }
        this.movement.process(this);
        this.totalDamage += ((int) this.weaponProperties.getDissipation());
   }
   virtual bool isDestroyed()
   {
        return this.destroyed;
   }
   virtual void damage(int damage, int damageType)
   {
        this.totalDamage += damage * damage;
   }
   virtual void givePoints(int total)
   {
      GameConfigurationUtil jtemp4;
        jtemp4 = GameConfigurationUtil_getInstance();
        ((void (*)(void *, int))JR_method(this.scoreableInterface, "addPoints"))(this.scoreableInterface, jtemp4.getCompetitionValue() * total);
   }
   virtual bool isExhausted()
   {
        if (this.totalDamage > this.getInitDamage() || this.totalDamage < 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual int getDamage(int damageType)
   {
        if (!this.isExhausted()) {
            int total;
            total = this.getInitDamage() - this.totalDamage;
            this.givePoints(total);
            return total;
        }
        return 0;
   }
   virtual void setDestroyed(bool destroyed)
   {
      BasicLayerProcessor jtemp5;
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            this.scoreableInterface = NoScoreable_getInstance();
            jtemp5 = DestroyedLayerProcessor_getInstance();
            jtemp5.add(this);
        }
   }
   virtual int getInitDamage()
   {
        return this.initDamage;
   }
   virtual void setAnimationInterface(Animation animationInterface)
   {
        this.animationInterface = animationInterface;
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
   virtual Animation getInitAnimationInterfaceP()
   {
        return this.initAnimationInterface;
   }
   virtual void setInitAnimationInterfaceP(Animation initAnimationInterface)
   {
        this.initAnimationInterface = initAnimationInterface;
   }
   virtual Animation getDestroyedAnimationInterface()
   {
        return this.destroyedAnimationInterface;
   }
   virtual AllBinaryLayer getOwnerLayerInterface()
   {
        return this.sourceLayerInterface;
   }
   virtual void setOwnerLayerInterface(AllBinaryLayer sourceLayerInterface)
   {
        this.sourceLayerInterface = sourceLayerInterface;
   }
   virtual void paint(Graphics graphics)
   {
        ViewPositionBase viewPosition;
        viewPosition = this.getViewPosition();
        this.animationInterface.paintXY(graphics, viewPosition.getX() - this.getHalfWidth(), viewPosition.getY() - this.getHalfHeight());
   }
   virtual void paintThreed(Graphics graphics)
   {
        ViewPositionBase viewPosition;
        viewPosition = this.getViewPosition();
        this.animationInterface.paintThreedXYZ(graphics, viewPosition.getX() - this.getHalfWidth(), viewPosition.getY() - this.getHalfHeight(), viewPosition.getZ() - this.getHalfDepth());
   }
   virtual Movement getMovement()
   {
        return this.movement;
   }
   virtual void setMovement(Movement movement)
   {
        this.movement = movement;
   }
   virtual int getType()
   {
        return WeaponLayer_getStaticType();
   }
   virtual int getMultiPlayerType()
   {
        return this.multiPlayerType;
   }
   virtual void setWeaponPropertiesP(WeaponProperties weaponProperties)
   {
        this.weaponProperties = weaponProperties;
   }
   virtual WeaponProperties getWeaponPropertiesP()
   {
        return this.weaponProperties;
   }
   virtual bool implmentsTickableInterface()
   {
        return true;
   }
   virtual void set_(JObject gl)
   {
        this.initAnimationInterface.set_(gl);
   }
};


void WeaponLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

int WeaponLayer_getStaticType()
{
        return 0;
}


