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
// package org.allbinary.game.score.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTextBox"
import "VirtualKeyboardEventHandler"
import "HighScoreUtil"
import "SimpleTextPaintable"
import "BasicColorFactory"
import "Paintable"
import "NullPaintable"
import "TextField"
import "Font"
import "OperatingSystemFactory"
import "GenericOperatingSystem"
import "InApplicationPurchaseFactory"
import "HighScoresFactoryInterface"
import "HighScoresHelperBaseInterface"
import "AbeClientInformationInterface"
import "GameInfo"
import "CommandListener"
import "HighScore"
import "BasicColor"
import "PostGameCommandFactory"
import "Graphics"

public class HighScoreTextBox : CustomTextBox
{
public:
   VirtualKeyboardEventHandler virtualKeyboardEventHandler;
   HighScoreUtil highScoreUtil;
   Paintable pleaseWait;
   Paintable paintable;
   bool submitted;

   void jfields_HighScoreTextBox()
   {
      BasicColorFactory jtemp1;
    this.virtualKeyboardEventHandler = VirtualKeyboardEventHandler_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.pleaseWait = (SimpleTextPaintable { }).jinit_SimpleTextPaintable_2(this.commonStrings.PLEASE_WAIT, jtemp1.WHITE);
    this.paintable = NullPaintable_getInstance();
    this.submitted = false;
   }
   HighScoreTextBox jinit_HighScoreTextBox_9(JObject highScoresFactoryInterface, JObject highScoresHelper, JObject abeClientInformation, GameInfo gameInfo, JObject cmdListener, JString name, HighScore highScore, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      OperatingSystemFactory jtemp2;
      InApplicationPurchaseFactory jtemp3;
      ABTextFieldItem jtemp4;
      {
        GenericOperatingSystem operatingSystemInterface;
        jinit_CustomTextBox_8(cmdListener, JR_lit("New High Score Enter Name:"), name, 12, (TextField_jclinit(), TextField_ANY), Font_getDefaultFont_0(), backgrounBasicColor, foregroundBasicColor);
        jfields_HighScoreTextBox();
        this.highScoreUtil = (HighScoreUtil { }).jinit_HighScoreUtil_7(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore);
        jtemp2 = OperatingSystemFactory_getInstance();
        operatingSystemInterface = jtemp2.getOperatingSystemInstance();
        if (operatingSystemInterface.isOverScan()) {
            JString username;
            jtemp3 = InApplicationPurchaseFactory_getInstance();
            username = jtemp3.getUserName();
            jtemp4 = this.getTextFieldItem();
            jtemp4.setString(username);
        }
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
      PostGameCommandFactory jtemp5;
        this.removeAllCommands();
        jtemp5 = PostGameCommandFactory_getInstance();
        jtemp5.addCommands(this);
        this.addCommand_1_Command((HighScoreUtil_jclinit(), HighScoreUtil_SUBMIT_TEXTBOX_COMMAND));
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void open()
   {
        this.virtualKeyboardEventHandler.open();
        this.paintable = NullPaintable_getInstance();
        CustomTextBox::open();
   }
   virtual void close()
   {
        this.virtualKeyboardEventHandler.close();
        this.paintable = this.pleaseWait;
        this.repaintBehavior.onChangeRepaint(this);
        CustomTextBox::close();
        this.removeCommand_1_Command((HighScoreUtil_jclinit(), HighScoreUtil_SUBMIT_TEXTBOX_COMMAND));
        this.update();
        if (this.submitted) {
            this.highScoreUtil.saveHighScore();
        } else {
        }
        this.paintable = NullPaintable_getInstance();
        this.repaintBehavior.onChangeRepaint(this);
   }
   virtual void update()
   {
      ABTextFieldItem jtemp6;
        JString name;
        jtemp6 = this.getTextFieldItem();
        name = jtemp6.getString();
        this.highScoreUtil.update(name);
        CustomTextBox::update();
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
        CustomTextBox::paint_1_Graphics(graphics);
        this.paintable.paint(graphics);
   }
   virtual void saveHighScore()
   {
        this.highScoreUtil.saveHighScore();
   }
   virtual void submit()
   {
        this.highScoreUtil.submit(this);
   }
};


void HighScoreTextBox_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


