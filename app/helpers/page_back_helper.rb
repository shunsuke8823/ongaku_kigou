module PageBackHelper
  def back_path
    if request.referrer.nil?
      root_path
    elsif request.host == URI.parse(request.referrer).host
      request.referrer
    else
      root_path
    end
  rescue URI::InvalidURIError
    root_path
  end
end
