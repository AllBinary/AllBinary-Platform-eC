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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Features"
import "ChoiceGroupImageFactory"
import "Image"
import "OpenGLFeatureFactory"
import "PreResourceImageUtil"
import "GL"
import "Graphics"

public class ChoiceGroupImageUtil : JObject
{
public:

   ChoiceGroupImageUtil jinit_ChoiceGroupImageUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void init()
   {
      OpenGLFeatureFactory jtemp1;
        Features features;
        ChoiceGroupImageFactory choiceGroupFactory;
        Image * imageArray;
        features = Features_getInstance();
        choiceGroupFactory = ChoiceGroupImageFactory_getInstance();
        imageArray = (void *)(choiceGroupFactory.getImageArray_0());
        jtemp1 = OpenGLFeatureFactory_getInstance();
        if (features.isDefault(jtemp1.OPENGL)) {
            PreResourceImageUtil preResourceImageUtil;
            int size;
            preResourceImageUtil = PreResourceImageUtil_getInstance();
            size = JR_len(imageArray);
            { int index; for (index = 0; index < size; index++) {
                imageArray[JR_index((void *)(imageArray), index)] = preResourceImageUtil.encapsulate(imageArray[JR_index((void *)(imageArray), index)]);
            } }
            choiceGroupFactory.init_1_ImageA((void *)(imageArray));
        }
   }
   virtual void update_1_GL(JObject gl)
   {
      OpenGLFeatureFactory jtemp2;
        Features features;
        ChoiceGroupImageFactory choiceGroupFactory;
        Image * imageArray;
        features = Features_getInstance();
        choiceGroupFactory = ChoiceGroupImageFactory_getInstance();
        imageArray = (void *)(choiceGroupFactory.getImageArray_0());
        jtemp2 = OpenGLFeatureFactory_getInstance();
        if (features.isDefault(jtemp2.OPENGL)) {
            PreResourceImageUtil preResourceImageUtil;
            int size;
            preResourceImageUtil = PreResourceImageUtil_getInstance();
            size = JR_len(imageArray);
            { int index; for (index = 0; index < size; index++) {
                preResourceImageUtil.updateGL(gl, imageArray[JR_index((void *)(imageArray), index)]);
            } }
        }
        choiceGroupFactory.init_1_ImageA((void *)(imageArray));
   }
   virtual void update_1_Graphics(Graphics graphics)
   {
      OpenGLFeatureFactory jtemp3;
        Features features;
        ChoiceGroupImageFactory choiceGroupFactory;
        Image * imageArray;
        features = Features_getInstance();
        choiceGroupFactory = ChoiceGroupImageFactory_getInstance();
        imageArray = (void *)(choiceGroupFactory.getImageArray_0());
        jtemp3 = OpenGLFeatureFactory_getInstance();
        if (features.isDefault(jtemp3.OPENGL)) {
            PreResourceImageUtil preResourceImageUtil;
            int size;
            preResourceImageUtil = PreResourceImageUtil_getInstance();
            size = JR_len(imageArray);
            { int index; for (index = 0; index < size; index++) {
                preResourceImageUtil.update(graphics, imageArray[JR_index((void *)(imageArray), index)]);
            } }
        }
        choiceGroupFactory.init_1_ImageA((void *)(imageArray));
   }
};

ChoiceGroupImageUtil ChoiceGroupImageUtil_instance;

void ChoiceGroupImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ChoiceGroupImageUtil_instance = (ChoiceGroupImageUtil { }).jinit_ChoiceGroupImageUtil_0();
}

ChoiceGroupImageUtil ChoiceGroupImageUtil_getInstance()
{
        return (ChoiceGroupImageUtil_jclinit(), ChoiceGroupImageUtil_instance);
}


