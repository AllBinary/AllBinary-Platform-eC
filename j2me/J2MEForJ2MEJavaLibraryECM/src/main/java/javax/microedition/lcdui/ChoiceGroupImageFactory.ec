/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package javax.microedition.lcdui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MIDPUtil"
import "Image"

public class ChoiceGroupImageFactory : JObject
{
public:
   char * multiOff;
   char * multiOn;
   char * radioOff;
   char * radioOn;
   MIDPUtil midpUtil;
   Image imgMultiOffO;
   Image imgMultiOnO;
   Image imgRadioOffO;
   Image imgRadioOnO;
   Image imgMultiOff;
   Image imgMultiOn;
   Image imgRadioOff;
   Image imgRadioOn;
   Image * imageArray;

   void jfields_ChoiceGroupImageFactory()
   {
    this.multiOff = ((char *) JR_arrayOfInt(sizeof(char), 105, ((char) (-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, ((char) (-12)), ((char) (-117)), 0, 0, 0, 6, 80, 76, 84, 69, ((char) (-1)), ((char) (-1)), ((char) (-1)), ((char) (-69)), ((char) (-69)), ((char) (-69)), ((char) (-57)), 75, ((char) (-33)), ((char) (-8)), 0, 0, 0, 30, 73, 68, 65, 84, 120, ((char) (-38)), 99, 96, 96, 96, 96, 12, 101, ((char) (-8)), ((char) (-51)), ((char) (-32)), ((char) (-64)), 32, ((char) (-64)), ((char) (-60)), ((char) (-64)), ((char) (-64)), ((char) (-128)), 11, 51, ((char) (-122)), 50, ((char) (-4)), 6, 0, 63, 116, 3, 1, 53, ((char) (-108)), 39, ((char) (-26)), 0, 0, 0, 0, 73, 69, 78, 68, ((char) (-82)), 66, 96, ((char) (-126))));
    this.multiOn = ((char *) JR_arrayOfInt(sizeof(char), 134, ((char) (-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, ((char) (-12)), ((char) (-117)), 0, 0, 0, 12, 80, 76, 84, 69, ((char) (-1)), ((char) (-1)), ((char) (-1)), ((char) (-69)), ((char) (-69)), ((char) (-69)), 106, 106, 106, 2, 2, 2, 106, ((char) (-103)), 14, ((char) (-47)), 0, 0, 0, 53, 73, 68, 65, 84, 120, ((char) (-38)), 99, 96, 96, 124, ((char) (-64)), ((char) (-16)), ((char) (-1)), ((char) (-77)), 3, ((char) (-45)), 65, ((char) (-111)), 15, 76, 12, 108, 12, 76, 12, ((char) (-4)), 12, 76, 12, 18, 12, 76, ((char) (-68)), 127, 24, ((char) (-104)), 126, 45, 96, 96, ((char) (-7)), ((char) (-11)), ((char) (-109)), ((char) (-127)), ((char) (-23)), ((char) (-65)), 3, 3, ((char) (-29)), 127, ((char) (-122)), ((char) (-113)), 0, 5, 37, 12, ((char) (-34)), 1, ((char) (-99)), ((char) (-83)), 100, 0, 0, 0, 0, 73, 69, 78, 68, ((char) (-82)), 66, 96, ((char) (-126))));
    this.radioOff = ((char *) JR_arrayOfInt(sizeof(char), 120, ((char) (-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, ((char) (-44)), ((char) (-62)), ((char) (-97)), ((char) (-75)), 0, 0, 0, 9, 80, 76, 84, 69, ((char) (-1)), ((char) (-1)), ((char) (-1)), ((char) (-69)), ((char) (-69)), ((char) (-69)), 106, 106, 106, ((char) (-44)), 13, ((char) (-1)), ((char) (-24)), 0, 0, 0, 42, 73, 68, 65, 84, 120, ((char) (-38)), 99, 96, 90, ((char) (-59)), ((char) (-64)), 32, ((char) (-63)), 48, ((char) (-127)), 65, ((char) (-127)), 65, ((char) (-127)), 41, ((char) (-127)), ((char) (-31)), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, ((char) (-6)), ((char) (-63)), 80, ((char) (-64)), ((char) (-64)), ((char) (-76)), ((char) (-118)), 1, 0, 113, 24, 5, 61, 73, ((char) (-68)), ((char) (-100)), 98, 0, 0, 0, 0, 73, 69, 78, 68, ((char) (-82)), 66, 96, ((char) (-126))));
    this.radioOn = ((char *) JR_arrayOfInt(sizeof(char), 131, ((char) (-119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, ((char) (-44)), ((char) (-62)), ((char) (-97)), ((char) (-75)), 0, 0, 0, 12, 80, 76, 84, 69, ((char) (-1)), ((char) (-1)), ((char) (-1)), ((char) (-69)), ((char) (-69)), ((char) (-69)), 106, 106, 106, 2, 2, 2, 106, ((char) (-103)), 14, ((char) (-47)), 0, 0, 0, 50, 73, 68, 65, 84, 120, ((char) (-38)), 5, ((char) (-63)), 65, 13, 0, 32, 12, 4, ((char) (-63)), ((char) (-19)), ((char) (-11)), ((char) (-117)), 1, 18, 68, ((char) (-100)), 10, 52, 19, 94, 72, 64, 17, 101, ((char) (-122)), 44, ((char) (-44)), ((char) (-29)), 98, ((char) (-52)), 89, 77, ((char) (-102)), 40, 2, 85, ((char) (-95)), ((char) (-73)), ((char) (-63)), ((char) (-104)), ((char) (-63)), 37, ((char) (-117)), 15, ((char) (-40)), 119, 10, 41, 78, 26, ((char) (-79)), 59, 0, 0, 0, 0, 73, 69, 78, 68, ((char) (-82)), 66, 96, ((char) (-126))));
    this.midpUtil = MIDPUtil_getInstance();
    this.imgMultiOffO = this.midpUtil.createImageFromByteArray((void *)(this.multiOff), 0, JR_len(this.multiOff));
    this.imgMultiOnO = this.midpUtil.createImageFromByteArray((void *)(this.multiOn), 0, JR_len(this.multiOn));
    this.imgRadioOffO = this.midpUtil.createImageFromByteArray((void *)(this.radioOff), 0, JR_len(this.radioOff));
    this.imgRadioOnO = this.midpUtil.createImageFromByteArray((void *)(this.radioOn), 0, JR_len(this.radioOn));
    this.imgMultiOff = this.imgMultiOffO;
    this.imgMultiOn = this.imgMultiOnO;
    this.imgRadioOff = this.imgRadioOffO;
    this.imgRadioOn = this.imgRadioOnO;
    this.imageArray = ((Image *) JR_arrayOfRef(4, this.imgMultiOff, this.imgMultiOn, this.imgRadioOff, this.imgRadioOn));
   }

   ChoiceGroupImageFactory jinit_ChoiceGroupImageFactory_0()
   {
      jinit_JObject_0();
      jfields_ChoiceGroupImageFactory();
      return this;
   }
   virtual Image * getImageArray_0()
   {
        return this.imageArray;
   }
   virtual void init_1_ImageA(Image * imageArray)
   {
        this.imgMultiOff = imageArray[JR_index((void *)(imageArray), 0)];
        this.imageArray[JR_index((void *)(this.imageArray), 0)] = this.imgMultiOff;
        this.imgMultiOn = imageArray[JR_index((void *)(imageArray), 1)];
        this.imageArray[JR_index((void *)(this.imageArray), 1)] = this.imgMultiOn;
        this.imgRadioOff = imageArray[JR_index((void *)(imageArray), 2)];
        this.imageArray[JR_index((void *)(this.imageArray), 2)] = this.imgRadioOff;
        this.imgRadioOn = imageArray[JR_index((void *)(imageArray), 3)];
        this.imageArray[JR_index((void *)(this.imageArray), 3)] = this.imgRadioOn;
   }
};

ChoiceGroupImageFactory ChoiceGroupImageFactory_instance;

void ChoiceGroupImageFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ChoiceGroupImageFactory_instance = (ChoiceGroupImageFactory { }).jinit_ChoiceGroupImageFactory_0();
}

ChoiceGroupImageFactory ChoiceGroupImageFactory_getInstance()
{
        return (ChoiceGroupImageFactory_jclinit(), ChoiceGroupImageFactory_instance);
}


