require "test_helper"

class MediaSourceAwsKeysTest < ActiveSupport::TestCase
  Post = Struct.new(:user)

  test "create_aws_key_functions_for_posts tolerates a post without a user" do
    post = Post.new(nil)

    assert_nothing_raised do
      MediaSource.create_aws_key_functions_for_posts([post])
    end
    assert_equal nil, post.aws_image_keys
    assert_equal nil, post.aws_video_key
  end

  test "create_aws_key_functions_for_posts still adds user key methods" do
    user = Object.new
    post = Post.new(user)

    MediaSource.create_aws_key_functions_for_posts([post])

    assert_respond_to user, :aws_profile_image_key
    assert_nil user.aws_profile_image_key
    assert_respond_to post, :aws_image_keys
    assert_nil post.aws_image_keys
  end
end
