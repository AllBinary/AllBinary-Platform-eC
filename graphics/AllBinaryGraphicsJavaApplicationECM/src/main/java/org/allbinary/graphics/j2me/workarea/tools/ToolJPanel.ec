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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "JButton"
import "JList"
import "GridLayout"
import "Font"
import "LinesGraphicItem"
import "MouseAdapter"
import "MouseEvent"
import "ToolFactory"

public class ToolJPanel : JPanel
{
public:
   JButton arcJButton;
   JButton charJButton;
   JList colorJList;
   JPanel colorJPanel;
   JButton dottedArcJButton;
   JButton dottedFillArcJButton;
   JButton dottedFillRectJButton;
   JButton dottedFillRountRectJButton;
   JButton dottedLineJButton;
   JButton dottedRectButton;
   JButton fillArcJButton;
   JButton fillRectJButton;
   JButton fillRoundRectJButton;
   JButton imageJButton;
   JButton lineJButton;
   JButton rectJButton;
   JButton roundRectJButton;
   JButton stringJButton;
   ToolJPanel jinit_ToolJPanel_0()
   {
      jinit_JPanel_0();
      {
        this.initComponents();
      }
      return this;
   }
   void initComponents()
   {
        this.lineJButton = (JButton { }).jinit_JButton_0();
        this.rectJButton = (JButton { }).jinit_JButton_0();
        this.arcJButton = (JButton { }).jinit_JButton_0();
        this.stringJButton = (JButton { }).jinit_JButton_0();
        this.charJButton = (JButton { }).jinit_JButton_0();
        this.roundRectJButton = (JButton { }).jinit_JButton_0();
        this.imageJButton = (JButton { }).jinit_JButton_0();
        this.fillArcJButton = (JButton { }).jinit_JButton_0();
        this.fillRectJButton = (JButton { }).jinit_JButton_0();
        this.fillRoundRectJButton = (JButton { }).jinit_JButton_0();
        this.dottedLineJButton = (JButton { }).jinit_JButton_0();
        this.dottedRectButton = (JButton { }).jinit_JButton_0();
        this.dottedArcJButton = (JButton { }).jinit_JButton_0();
        this.dottedFillRectJButton = (JButton { }).jinit_JButton_0();
        this.dottedFillArcJButton = (JButton { }).jinit_JButton_0();
        this.dottedFillRountRectJButton = (JButton { }).jinit_JButton_0();
        this.colorJPanel = (JPanel { }).jinit_JPanel_0();
        this.colorJList = (JList { }).jinit_JList_0();
        this.setLayout((GridLayout { }).jinit_GridLayout_2(17, 1));
        this.lineJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.lineJButton.setText(LinesGraphicItem_getStaticName());
        this.lineJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.lineJButton);
        this.rectJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.rectJButton.setText(JR_lit("Rect"));
        this.rectJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.rectJButton);
        this.arcJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.arcJButton.setText(JR_lit("Arc"));
        this.arcJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.arcJButton);
        this.stringJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.stringJButton.setText(JR_lit("String"));
        this.stringJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.stringJButton);
        this.charJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.charJButton.setText(JR_lit("Char"));
        this.charJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.charJButton);
        this.roundRectJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.roundRectJButton.setText(JR_lit("Round Rect"));
        this.roundRectJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.roundRectJButton);
        this.imageJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.imageJButton.setText(JR_lit("Image"));
        this.imageJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.imageJButton);
        this.fillArcJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.fillArcJButton.setText(JR_lit("Fill Arc"));
        this.fillArcJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.fillArcJButton);
        this.fillRectJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.fillRectJButton.setText(JR_lit("Fill Rect"));
        this.fillRectJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.fillRectJButton);
        this.fillRoundRectJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.fillRoundRectJButton.setText(JR_lit("Fill Rnd Rect"));
        this.fillRoundRectJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.fillRoundRectJButton);
        this.dottedLineJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.dottedLineJButton.setText(JR_lit("Dot Line"));
        this.dottedLineJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.dottedLineJButton);
        this.dottedRectButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.dottedRectButton.setText(JR_lit("Dot Rect"));
        this.dottedRectButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.dottedRectButton);
        this.dottedArcJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.dottedArcJButton.setText(JR_lit("Dot Arc"));
        this.dottedArcJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.dottedArcJButton);
        this.dottedFillRectJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.dottedFillRectJButton.setText(JR_lit("Dot Fill Rect"));
        this.dottedFillRectJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.dottedFillRectJButton);
        this.dottedFillArcJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.dottedFillArcJButton.setText(JR_lit("Dot Fill Arc"));
        this.dottedFillArcJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.dottedFillArcJButton);
        this.dottedFillRountRectJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.dottedFillRountRectJButton.setText(JR_lit("Dot Fill Rnd Rect"));
        this.dottedFillRountRectJButton.addMouseListener(null /* Java anonymous class of MouseAdapter: not converted */);
        this.add(this.dottedFillRountRectJButton);
        this.colorJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        this.colorJPanel.add(this.colorJList);
        this.add(this.colorJPanel);
   }
   void dottedFillRountRectJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp1;
        jtemp1 = ToolFactory_getInstance();
        jtemp1.setSelectedTool(this.dottedFillRountRectJButton.getText());
   }
   void dottedFillArcJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp2;
        jtemp2 = ToolFactory_getInstance();
        jtemp2.setSelectedTool(this.dottedFillArcJButton.getText());
   }
   void dottedFillRectJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp3;
        jtemp3 = ToolFactory_getInstance();
        jtemp3.setSelectedTool(this.dottedFillRectJButton.getText());
   }
   void dottedArcJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp4;
        jtemp4 = ToolFactory_getInstance();
        jtemp4.setSelectedTool(this.dottedArcJButton.getText());
   }
   void dottedRectButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp5;
        jtemp5 = ToolFactory_getInstance();
        jtemp5.setSelectedTool(this.dottedRectButton.getText());
   }
   void dottedLineJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp6;
        jtemp6 = ToolFactory_getInstance();
        jtemp6.setSelectedTool(this.dottedLineJButton.getText());
   }
   void fillRoundRectJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp7;
        jtemp7 = ToolFactory_getInstance();
        jtemp7.setSelectedTool(this.fillRoundRectJButton.getText());
   }
   void fillRectJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp8;
        jtemp8 = ToolFactory_getInstance();
        jtemp8.setSelectedTool(this.fillRectJButton.getText());
   }
   void fillArcJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp9;
        jtemp9 = ToolFactory_getInstance();
        jtemp9.setSelectedTool(this.fillArcJButton.getText());
   }
   void imageJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp10;
        jtemp10 = ToolFactory_getInstance();
        jtemp10.setSelectedTool(this.imageJButton.getText());
   }
   void roundRectJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp11;
        jtemp11 = ToolFactory_getInstance();
        jtemp11.setSelectedTool(this.roundRectJButton.getText());
   }
   void charJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp12;
        jtemp12 = ToolFactory_getInstance();
        jtemp12.setSelectedTool(this.charJButton.getText());
   }
   void stringJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp13;
        jtemp13 = ToolFactory_getInstance();
        jtemp13.setSelectedTool(this.stringJButton.getText());
   }
   void arcJButtonMousePressed(MouseEvent evt)
   {
      ToolFactory jtemp14;
        jtemp14 = ToolFactory_getInstance();
        jtemp14.setSelectedTool(this.arcJButton.getText());
   }
   void rectJButtonMouseClicked(MouseEvent evt)
   {
      ToolFactory jtemp15;
        jtemp15 = ToolFactory_getInstance();
        jtemp15.setSelectedTool(this.rectJButton.getText());
   }
   void lineJButtonMouseClicked(MouseEvent evt)
   {
      ToolFactory jtemp16;
        jtemp16 = ToolFactory_getInstance();
        jtemp16.setSelectedTool(this.lineJButton.getText());
   }
};


void ToolJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


