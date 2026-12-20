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
// package org.allbinary.game.layer.building
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SelectionHudPaintable"
import "LogUtil"
import "NumberStringHud"
import "NullPathFindingLayer"
import "PathFindingLayerInterface"
import "NumberStringHudFactory"
import "BasicHudFactory"
import "BasicColor"
import "CommonStrings"
import "Font"
import "Graphics"
import "MathUtil"
import "MyFontProcessor"
import "BuildingLayer"

public class BuildingInfoHudPaintable : SelectionHudPaintable
{
public:
   LogUtil logUtil;
   JString HEALTH;
   NumberStringHud productivityHud;
   NumberStringHud efficiencyHud;
   NumberStringHud healthHud;
   NumberStringHud maxHealthHud;
   JObject rtsLayer;
   int currentHealth;

   void jfields_BuildingInfoHudPaintable()
   {
    this.logUtil = LogUtil_getInstance();
    this.HEALTH = JR_lit("Health:");
    this.rtsLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
    this.currentHealth = 0;
   }
   BuildingInfoHudPaintable jinit_BuildingInfoHudPaintable_0()
   {
      jinit_SelectionHudPaintable_0();
      jfields_BuildingInfoHudPaintable();
      {
        NumberStringHudFactory numberStringHudFactory;
        NumberStringHud productivityHud;
        NumberStringHud efficiencyHud;
        NumberStringHud healthHud;
        NumberStringHud maxHealthHud;
        numberStringHudFactory = NumberStringHudFactory_getInstance();
        productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicHudFactory basicHudFactory;
            BasicColor basicColor;
            int textX;
            int y;
            basicHudFactory = BasicHudFactory_getInstance();
            basicColor = this.getBasicColorP();
            textX = this.textX;
            y = this.y;
            productivityHud = (BuildingInfoHudPaintable_BuildingNumberHud { }).jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(JR_lit("Productivity:"), 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            efficiencyHud = (BuildingInfoHudPaintable_BuildingNumberHud { }).jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(JR_lit("Efficiency:"), 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            healthHud = (BuildingInfoHudPaintable_BuildingNumberHud { }).jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            maxHealthHud = (BuildingInfoHudPaintable_BuildingNumberHud { }).jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(JR_lit("/ "), 99999, basicHudFactory, basicColor, textX, y, 3, this.HEALTH.length() + 1, false);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      MathUtil jtemp1;
        Font font;
        int totalLength;
        font = graphics.getFont_0();
        jtemp1 = MathUtil_getInstance();
        totalLength = this.HEALTH.length() + jtemp1.getTotalDigits(this.currentHealth);
        this.maxHealthHud.setX(this.textX + MyFontProcessor_defaultStringWidth(font, totalLength));
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        SelectionHudPaintable::setBasicColorP(basicColor);
        this.productivityHud.setBasicColorP(basicColor);
        this.efficiencyHud.setBasicColorP(basicColor);
        this.healthHud.setBasicColorP(basicColor);
        this.maxHealthHud.setBasicColorP(basicColor);
   }
   virtual void paint(Graphics graphics)
   {
      Animation jtemp2;
        SelectionHudPaintable::paint(graphics);
        this.myFontProcessor.process(graphics);
        this.productivityHud.paint(graphics);
        this.efficiencyHud.paint(graphics);
        this.healthHud.paint(graphics);
        this.maxHealthHud.paint(graphics);
        jtemp2 = this.getAnimationInterface();
        jtemp2.paintXY(graphics, this.imageX, this.y);
   }
   virtual void updateSelectionInfo()
   {
      Health jtemp3;
      Health jtemp4;
        BuildingLayer buildingLayer;
        buildingLayer = ((BuildingLayer)(this.rtsLayer));
        this.setName(buildingLayer.getName());
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface());
        this.productivityHud.set_(buildingLayer.getProductivity());
        this.efficiencyHud.set_(buildingLayer.getEfficiency() / 100);
        jtemp3 = buildingLayer.getHealthInterface();
        this.currentHealth = jtemp3.getHealth();
        this.healthHud.set_(this.currentHealth);
        this.myFontProcessor = this.updateMyFontProcessor;
        jtemp4 = buildingLayer.getHealthInterface();
        this.maxHealthHud.set_(jtemp4.getMaxHealth());
   }
   virtual void setRtsLayer(JObject rtsLayer)
   {
        this.rtsLayer = rtsLayer;
   }
};

BuildingInfoHudPaintable BuildingInfoHudPaintable_instance;

void BuildingInfoHudPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BuildingInfoHudPaintable_instance = (BuildingInfoHudPaintable { }).jinit_BuildingInfoHudPaintable_0();
}

BuildingInfoHudPaintable BuildingInfoHudPaintable_getInstance()
{
        return (BuildingInfoHudPaintable_jclinit(), BuildingInfoHudPaintable_instance);
}

public class BuildingInfoHudPaintable_BuildingNumberHud : NumberStringHud
{
public:
   int baseTextX;
   int baseY;
   int row;
   int prefixLength;
   bool positionBeforeMeasurement;
   BuildingInfoHudPaintable jouter_BuildingInfoHudPaintable_BuildingNumberHud;
   BuildingInfoHudPaintable_BuildingNumberHud jinit_BuildingInfoHudPaintable_BuildingNumberHud_9(JString label, int maximum, BasicHudFactory basicHudFactory, BasicColor basicColor, int baseTextX, int baseY, int row, int prefixLength, bool positionBeforeMeasurement)
   {
      {
            jinit_NumberStringHud_6(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor);
            this.baseTextX = baseTextX;
            this.baseY = baseY;
            this.row = row;
            this.prefixLength = prefixLength;
            this.positionBeforeMeasurement = positionBeforeMeasurement;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
            Font font;
            if (!this.positionBeforeMeasurement) {
                NumberStringHud::updateMeasurement(graphics);
            }
            font = graphics.getFont_0();
            this.updateMaxWidth = this.baseTextX + this.prefixLength * font.getHeight_0();
            this.updateMaxHeight = this.baseY + this.row * font.getHeight_0();
            if (this.positionBeforeMeasurement) {
                NumberStringHud::updateMeasurement(graphics);
            }
   }
};


void BuildingInfoHudPaintable_BuildingNumberHud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


