module Input
  C  = 13
  Z  = 14
  #F3    = 20
  SHIFT  = 21
  CTRL  = 22
  ALT    = 23
  #F4    = 24
  F5     = 25
  F6     = 26
  F7     = 27
  F8     = 28
  F9     = 29
  LeftMouseKey  = 38
  RightMouseKey = 40
  PAGEUP = L
  PAGEDOWN = R
  ITEMKEYS      = [Input::F5,Input::F6,Input::SHIFT]
  ITEMKEYSNAMES = [_INTL("F5"),_INTL("F6"),_INTL("Shift")]

  def self.getstate(button)
    self.pressex?(button)
  end
end

module Mouse
  module_function

  # Returns the position of the mouse relative to the game window.
  def getMousePos(catch_anywhere = false)
    # Check whether mouse coordinates are supported.
    return nil unless Input.respond_to?(:mouse_x)
    return nil unless Input.respond_to?(:mouse_y)

    x = Input.mouse_x
    y = Input.mouse_y

    # Check whether the mouse is inside the game window.
    unless catch_anywhere
      if System.respond_to?(:mouse_in_window)
        return nil unless System.mouse_in_window
      else
        # Fallback for MKXP versions without mouse_in_window.
        return nil if x < 0 || y < 0
        return nil if x >= Graphics.width || y >= Graphics.height
      end
    end

    return x, y
  end
end