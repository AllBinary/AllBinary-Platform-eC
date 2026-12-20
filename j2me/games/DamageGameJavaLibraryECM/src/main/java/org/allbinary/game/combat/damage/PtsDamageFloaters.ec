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
// package org.allbinary.game.combat.damage
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DamageFloaters"
import "BasicColorSetUtil"
import "AllBinaryLayer"
import "CircularIndexUtil"
import "PrimitiveLongUtil"
import "BasicColorArrayIndexer"
import "BasicColor"
import "BasicColorFactory"
import "CharArrayFactory"
import "MyRandomFactory"
import "ViewPositionBase"
import "Graphics"

public class PtsDamageFloaters : DamageFloaters
{
public:
   BasicColorSetUtil basicSetColorUtil;
   AllBinaryLayer layerInterface;
   int * lastDamage;
   uint16 * * lastDamageString;
   int * lastDamageStringSizeArray;
   CircularIndexUtil circularIndexUtil;
   PrimitiveLongUtil primitiveLongUtil;
   MyRandomFactory myRandomFactory;

   void jfields_PtsDamageFloaters()
   {
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    this.lastDamage = ((int *) JR_newArray(sizeof(int), 5));
    this.lastDamageString = ((uint16 * *) JR_newArray2(sizeof(uint16), 2, 5, 0));
    this.lastDamageStringSizeArray = ((int *) JR_newArray(sizeof(int), 5));
    this.circularIndexUtil = CircularIndexUtil_createInstance(5);
    this.myRandomFactory = MyRandomFactory_getInstance();
   }
   PtsDamageFloaters jinit_PtsDamageFloaters_1(AllBinaryLayer layerInterface)
   {
      CharArrayFactory jtemp5;
      jinit_DamageFloaters_0();
      jfields_PtsDamageFloaters();
      {
        uint16 * CHAR_ARRAY;
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(100000);
        this.layerInterface = layerInterface;
        jtemp5 = CharArrayFactory_getInstance();
        CHAR_ARRAY = (void *)(jtemp5.getZeroCharArray());
        { int index; for (index = JR_len(this.lastDamageString) - 1; index >= 0; index--) {
            this.lastDamageString[JR_index((void *)(this.lastDamageString), index)] = CHAR_ARRAY;
        } }
      }
      return this;
   }
   virtual void add(int damage)
   {
        int index;
        index = this.circularIndexUtil.getIndex();
        this.lastDamage[JR_index((void *)(this.lastDamage), index)] = damage;
        this.lastDamageString[JR_index((void *)(this.lastDamageString), index)] = (void *)(this.primitiveLongUtil.getCharArray(this.lastDamage[JR_index((void *)(this.lastDamage), index)]));
        this.lastDamageStringSizeArray[JR_index((void *)(this.lastDamageStringSizeArray), index)] = this.primitiveLongUtil.getCurrentTotalDigits();
        this.circularIndexUtil.next();
   }
   virtual void paint(Graphics graphics)
   {
        ViewPositionBase viewPosition;
        int x;
        int y;
        viewPosition = this.layerInterface.getViewPosition();
        x = viewPosition.getX();
        y = viewPosition.getY();
        { int index; for (index = JR_len(this.lastDamage) - 1; index >= 0; index--) {
            if (this.lastDamage[JR_index((void *)(this.lastDamage), index)] != 0) {
                int delta;
                delta = 10 * (index + 2);
                this.basicSetColorUtil.setBasicColorP(graphics, (PtsDamageFloaters_jclinit(), PtsDamageFloaters_basicColorArrayIndexer).get_());
                graphics.drawChars_6_charAintintintintint((void *)(this.lastDamageString[JR_index((void *)(this.lastDamageString), index)]), 0, this.lastDamageStringSizeArray[JR_index((void *)(this.lastDamageStringSizeArray), index)], x - this.myRandomFactory.getNextInt(delta), y - delta, 0);
                (PtsDamageFloaters_jclinit(), PtsDamageFloaters_basicColorArrayIndexer).next();
            }
            this.lastDamage[JR_index((void *)(this.lastDamage), index)] = 0;
        } }
   }
};

BasicColorArrayIndexer PtsDamageFloaters_basicColorArrayIndexer;

void PtsDamageFloaters_jclinit()
{
   static bool jdone = false;
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
      BasicColorFactory jtemp3;
      BasicColorFactory jtemp4;
   if (jdone) return;
   jdone = true;
   jtemp1 = BasicColorFactory_getInstance();
    jtemp2 = BasicColorFactory_getInstance();
    jtemp3 = BasicColorFactory_getInstance();
    jtemp4 = BasicColorFactory_getInstance();
    
   PtsDamageFloaters_basicColorArrayIndexer = (BasicColorArrayIndexer { }).jinit_BasicColorArrayIndexer_1((void *)(((BasicColor *) JR_arrayOfRef(4, jtemp1.WHITE, jtemp2.RED, jtemp3.YELLOW, jtemp4.BLUE))));
}


